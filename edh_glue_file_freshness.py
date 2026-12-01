"""
===============================================================================
METADATA-DRIVEN PRE-INGESTION VALIDATION
===============================================================================

Runs every active PRE_INGESTION rule for the requested sources, then returns.
The state machine starts ingestion only when this job succeeds. A failure here
raises, Glue marks the run FAILED, and ingestion is not started.

Nothing in this file names a source, an object, a bucket, a file, or a
threshold. Those come from Snowflake:

    OBJECT_VALIDATION_CONFIG   what to run (read)
    OBJECT_CONFIG              where the source file lives (read)
    JOB_CONFIG                 which job owns the object (read)
    OBJECT_VALIDATION_LOG      one row per rule execution (written)

SOURCE_FILE_FRESHNESS checks a source file only when the object's job reads
files. JOB_CONFIG.SOURCE_DB is that reader, the same column ingestion branches
on. S3 reads OBJECT_CONFIG.SOURCE_S3_PATH. SNOWFLAKE, ORACLE, SQLSERVER and
NEON_POSTGRESQL read SOURCE_QUERY and have no source file. A query reader is
ERROR for this check even when SOURCE_S3_PATH is filled in, because ingestion
will not open that prefix. The path is not taken from the validation row.

PRE_INGESTION rules are always critical. A row with IS_CRITICAL other than
TRUE, or with COLUMN_NAME set, is rejected and fails the run. This job does
not read columns inside a file. Post-ingestion checks, including
DATA_FRESHNESS, stay in the other Glue job and are not loaded here
(VALIDATION_STAGE is the filter).

There is no JOB_LOG row yet. JOB_LOG_ID and OBJECT_LOG_ID are written NULL, so
those two columns must allow NULL. OBJECT_VALIDATION_LOG has no
VALIDATION_STAGE column; the stage is stored in EFFECTIVE_PARAMS and
VALIDATION_DETAILS so the post-ingestion insert column list stays the same.
The logged status is the existing vocabulary: SUCCESS (pass), FAILED (fail),
ERROR (could not run). The state machine already treats FAILED and ERROR as
a failure.

A rule runs when its RUN_FREQUENCY is EVERY_RUN or equals the job's
JOB_FREQUENCY. Any other frequency is skipped. An inactive validation row is
not read. An inactive object, or an object whose job is not an active GLUE
job, is not part of this load and is skipped. A validation row whose
OBJECT_ID is not in OBJECT_CONFIG fails the run, because the file location
cannot be known.


SOURCE_FILE_FRESHNESS
---------------------
VALIDATION_PARAMS supplies max_age_hours. The newest data file under
SOURCE_S3_PATH must have been modified at or after (run start - max_age_hours).
Keys in a "_tmp_" folder are ingestion scratch and are ignored, and so are
zero-byte keys. The check lists S3; it does not read file contents.

    SUCCESS  newest file is inside the configured window
    FAILED   no data file, or the newest file is older than the window
    ERROR    the check could not run


GLUE JOB PARAMETERS
-------------------
  --JOB_NAME              Standard Glue job name.
  --SNOWFLAKE_CONNECTION  Glue connection for all Snowflake I/O. The state
                          machine does not pass this; it is a default argument
                          on the job.
  --SOURCE_NAME           One source or a comma-separated list, the same value
                          passed to ingestion. It selects rows. It is not a
                          default source.


SCRIPT LAYOUT
-------------
  1.  LOGGING           structured JSON logging
  2.  CONSTANTS         metadata table names and the shared log vocabulary
  3.  RETRY             transient-error retry wrapper
  4.  SNOWFLAKE / S3    connection, parameterised statements, S3 listing
  5.  AUDIT LOGGING     OBJECT_VALIDATION_LOG insert and update
  6.  METADATA          load PRE_INGESTION rules and reject illegal ones
  7.  SOURCE FILES      listing and the freshness decision
  8.  ORCHESTRATION     dispatch by VALIDATION_TYPE, then the run driver
  9.  ENTRY POINT       Glue argument parsing and bootstrap
"""

from __future__ import annotations

import contextlib
import json
import logging
import random
import sys
import threading
import time
import uuid
from collections.abc import Callable, Generator, Sequence
from datetime import datetime, timedelta, timezone
from decimal import Decimal
from typing import Any, NamedTuple

import boto3
import snowflake.connector
from awsglue.context import GlueContext
from awsglue.job import Job
from awsglue.utils import getResolvedOptions
from botocore.exceptions import (
    ClientError,
    ConnectTimeoutError,
    EndpointConnectionError,
    ReadTimeoutError,
)
from cryptography.hazmat.backends import default_backend
from cryptography.hazmat.primitives import serialization
from pyspark.context import SparkContext

# =============================================================================
# 1. LOGGING
# =============================================================================
# One JSON object per line, so CloudWatch Logs Insights can query fields
# directly. LogContextFilter adds run_id, JOB_ID, object_id and validation_id
# from thread-local storage to every record.

log_context: threading.local = threading.local()
LOG_CONTEXT_FIELDS: tuple[str, ...] = ("run_id", "JOB_ID", "object_id", "validation_id")


def set_log_context(**fields: Any) -> None:
    """
    Sets context fields (names from LOG_CONTEXT_FIELDS) on this thread's
    subsequent log records. A None value leaves the existing value in place.
    """
    for field, value in fields.items():
        if value is not None:
            setattr(log_context, field, value)


def clear_log_context(*fields: str) -> None:
    """Clears the named context fields, or all of them when none are named."""
    for field in fields or LOG_CONTEXT_FIELDS:
        if hasattr(log_context, field):
            delattr(log_context, field)


class LogContextFilter(logging.Filter):
    """Copies the current thread's context fields onto every record."""

    def filter(self, record: logging.LogRecord) -> bool:
        for field in LOG_CONTEXT_FIELDS:
            setattr(record, field, getattr(log_context, field, None))
        return True


class JsonLogFormatter(logging.Formatter):
    """Renders each record as a single-line JSON object."""

    def format(self, record: logging.LogRecord) -> str:
        payload: dict[str, Any] = {
            "timestamp": datetime.fromtimestamp(
                record.created, tz=timezone.utc
            ).isoformat(),
            "level": record.levelname,
            "logger": record.name,
            "thread": record.threadName,
            "message": record.getMessage(),
        }
        for field in LOG_CONTEXT_FIELDS:
            payload[field] = getattr(record, field, None)
        if record.exc_info:
            payload["exception"] = self.formatException(record.exc_info)
        return json.dumps(payload, default=str)


THIRD_PARTY_LOG_LEVELS: dict[str, int] = {
    "snowflake.connector": logging.WARNING,
    "boto3": logging.WARNING,
    "botocore": logging.WARNING,
    "urllib3": logging.WARNING,
    "py4j": logging.WARNING,
}

JSON_HANDLER_NAME: str = "edh-json-stdout"


def configure_root_json_logging() -> None:
    """
    Attaches the JSON stdout handler to the root logger once. The handler is
    found by name, so loading the module twice does not add a second one.
    """
    root = logging.getLogger()

    if not any(handler.get_name() == JSON_HANDLER_NAME for handler in root.handlers):
        handler = logging.StreamHandler(sys.stdout)
        handler.set_name(JSON_HANDLER_NAME)
        handler.setFormatter(JsonLogFormatter())
        handler.addFilter(LogContextFilter())
        root.addHandler(handler)
        root.setLevel(logging.INFO)

    for logger_name, level in THIRD_PARTY_LOG_LEVELS.items():
        logging.getLogger(logger_name).setLevel(level)

    logging.captureWarnings(True)


configure_root_json_logging()

log_main: logging.Logger = logging.getLogger("main")
log_snowflake: logging.Logger = logging.getLogger("snowflake")
log_audit: logging.Logger = logging.getLogger("audit")
log_metadata: logging.Logger = logging.getLogger("metadata")
log_validation: logging.Logger = logging.getLogger("validation")

glue_client = boto3.client("glue")
secrets_manager_client = boto3.client("secretsmanager")
s3_client = boto3.client("s3")


def utc_now() -> datetime:
    """Naive UTC datetime, matching Snowflake TIMESTAMP_NTZ columns."""
    return datetime.now(timezone.utc).replace(tzinfo=None)


def calculate_elapsed_seconds(
    start_time: datetime | None, end_time: datetime
) -> int | None:
    """Whole seconds between two timestamps, or None without a start time."""
    if start_time is None:
        return None
    return int((end_time - start_time).total_seconds())


def log_execution_outcome(
    logger: logging.Logger,
    scope: str,
    status: str,
    start_time: datetime | None,
    end_time: datetime,
    **fields: Any,
) -> None:
    """
    Logs the closing line of a run or rule:
    "<scope> <status> K=V ... DURATION=Ns". A FAILED run line carries the
    traceback of the exception being handled.
    """
    details = "".join(f"{name}={value} " for name, value in fields.items())
    if status == "FAILED" and sys.exc_info()[0] is not None:
        log = logger.exception
    elif status == VALIDATION_STATUS_SUCCESS:
        log = logger.info
    else:
        log = logger.warning
    log(
        "%s %s %sDURATION=%ss",
        scope,
        status,
        details,
        calculate_elapsed_seconds(start_time, end_time),
    )


def generate_run_id() -> str:
    """A RUN_ID: millisecond UTC timestamp + UUID4, sortable and unique."""
    return utc_now().strftime("%Y%m%d%H%M%S%f")[:-3] + "_" + str(uuid.uuid4())


def to_decimal(value: Any | None) -> Decimal | None:
    """Coerces a value to Decimal for NUMBER columns; None passes through."""
    if value is None or isinstance(value, Decimal):
        return value
    return Decimal(value)


def serialize_to_json(value: Any | None) -> str | None:
    """JSON text for a VARCHAR log column; None passes through."""
    return None if value is None else json.dumps(value, default=str)


def split_comma_list(value: str | None) -> list[str]:
    """
    Splits a comma-separated string into trimmed, de-duplicated entries in
    first-seen order. Same rules as ingestion's --SOURCE_NAME.
    """
    unique_values: list[str] = []
    for raw_item in (value or "").split(","):
        item = raw_item.strip()
        if item and item not in unique_values:
            unique_values.append(item)
    return unique_values


def as_naive_utc(value: datetime) -> datetime:
    """UTC datetime with tzinfo removed, so it compares with utc_now()."""
    if value.tzinfo is None:
        return value
    return value.astimezone(timezone.utc).replace(tzinfo=None)


class RuntimeConfig:
    """Values supplied by the Glue job arguments; start_file_freshness_run() fills them in."""

    def __init__(self) -> None:
        self.snowflake_connection: str | None = None


RUNTIME = RuntimeConfig()


# =============================================================================
# 2. CONSTANTS
# =============================================================================

# Reference time of every freshness check, fixed once per Glue run (UTC).
RUN_START: datetime = utc_now()

METADATA_SCHEMA: str = "EDH_POC_DB.METADATA_CONFIG"
JOB_CONFIG_TABLE: str = f"{METADATA_SCHEMA}.JOB_CONFIG"
OBJECT_CONFIG_TABLE: str = f"{METADATA_SCHEMA}.OBJECT_CONFIG"
VALIDATION_CONFIG_TABLE: str = f"{METADATA_SCHEMA}.OBJECT_VALIDATION_CONFIG"
VALIDATION_LOG_TABLE: str = f"{METADATA_SCHEMA}.OBJECT_VALIDATION_LOG"
VALIDATION_LOG_SEQUENCE: str = f"{METADATA_SCHEMA}.OBJECT_VALIDATION_LOG_ID_SEQ"

GLUE_VALIDATION_ENGINE: str = "GLUE"
GLUE_JOB_TYPE: str = "GLUE"
EVERY_RUN_FREQUENCY: str = "EVERY_RUN"
S3_SOURCE_DB: str = "S3"

# This job's own identity. The stage and engine select rows; they are not
# thresholds. SOURCE_FILE_FRESHNESS is the VALIDATION_TYPE this process knows
# how to execute. A new source does not need a new entry. A new check does.
PRE_INGESTION_STAGE: str = "PRE_INGESTION"
SOURCE_FILE_FRESHNESS_TYPE: str = "SOURCE_FILE_FRESHNESS"
FRESHNESS_MAX_AGE_PARAM: str = "max_age_hours"

# Ingestion's scratch-folder prefix. Keys under it are not source files.
TEMP_PATH_PREFIX: str = "_tmp_"

VALIDATION_STATUS_STARTED: str = "STARTED"
VALIDATION_STATUS_SUCCESS: str = "SUCCESS"
VALIDATION_STATUS_FAILED: str = "FAILED"
VALIDATION_STATUS_ERROR: str = "ERROR"

VALIDATION_LOG_COLUMNS: list[str] = [
    "VALIDATION_LOG_ID",
    "VALIDATION_ID",
    "OBJECT_ID",
    "JOB_LOG_ID",
    "OBJECT_LOG_ID",
    "LAYER",
    "SOURCE_NAME",
    "EXPECTED_VALUE",
    "ACTUAL_VALUE",
    "STATUS",
    "MESSAGE",
    "EFFECTIVE_PARAMS",
    "START_TIME",
    "END_TIME",
    "EXECUTION_TIME_SEC",
    "VALIDATION_DETAILS",
]

# Columns that identify one specific insert (see is_own_committed_insert).
INSERT_IDENTITY_COLUMNS: tuple[str, ...] = (
    "VALIDATION_ID",
    "OBJECT_LOG_ID",
    "STATUS",
    "START_TIME",
)

MAX_LOG_INSERT_ATTEMPTS: int = 4


# =============================================================================
# 3. RETRY
# =============================================================================


class RetryPolicy(NamedTuple):
    """How many attempts execute_with_retry() makes and how long it waits."""

    max_attempts: int
    base_delay_seconds: float
    max_delay_seconds: float


CONTROL_PLANE_RETRY_POLICY: RetryPolicy = RetryPolicy(
    max_attempts=4, base_delay_seconds=1.0, max_delay_seconds=20.0
)

TRANSIENT_EXCEPTION_TYPES: tuple[type, ...] = (
    ConnectionError,
    TimeoutError,
    EndpointConnectionError,
    ConnectTimeoutError,
    ReadTimeoutError,
    snowflake.connector.errors.OperationalError,
)

RETRYABLE_CLIENT_ERROR_CODES: frozenset = frozenset(
    """
    Throttling ThrottlingException RequestTimeout RequestTimeoutException
    TooManyRequestsException SlowDown ServiceUnavailable InternalError
    InternalFailure 500 502 503 504
""".split()
)


def is_transient_error(exc: BaseException) -> bool:
    """True if `exc` looks like a transient network/service failure."""
    if isinstance(exc, TRANSIENT_EXCEPTION_TYPES):
        return True

    if isinstance(exc, ClientError):
        error_code = exc.response.get("Error", {}).get("Code", "")
        status_code = str(
            exc.response.get("ResponseMetadata", {}).get("HTTPStatusCode", "")
        )
        return (
            error_code in RETRYABLE_CLIENT_ERROR_CODES
            or status_code in RETRYABLE_CLIENT_ERROR_CODES
        )

    return False


def calculate_backoff_delay(
    attempt: int, base_delay_seconds: float, max_delay_seconds: float
) -> float:
    """Capped exponential backoff plus up to 25% jitter for retry `attempt`."""
    delay = min(max_delay_seconds, base_delay_seconds * (2 ** (attempt - 1)))
    return delay + random.uniform(0, delay * 0.25)


def execute_with_retry(
    func: Callable[..., Any],
    *args: Any,
    description: str,
    logger: logging.Logger,
    policy: RetryPolicy = CONTROL_PLANE_RETRY_POLICY,
    **kwargs: Any,
) -> Any:
    """
    Calls func(*args, **kwargs), retrying transient errors with backoff. A
    non-transient error, or the last attempt's error, propagates unchanged.
    func must be safe to repeat.
    """
    attempt = 1
    while True:
        try:
            return func(*args, **kwargs)
        except Exception as exc:
            if not is_transient_error(exc) or attempt >= policy.max_attempts:
                raise
            delay = calculate_backoff_delay(
                attempt, policy.base_delay_seconds, policy.max_delay_seconds
            )
            logger.warning(
                "Transient error during %s (attempt %s/%s): %s. Retrying in %.1fs.",
                description,
                attempt,
                policy.max_attempts,
                exc,
                delay,
            )
            time.sleep(delay)
            attempt += 1


# =============================================================================
# 4. SNOWFLAKE / S3 I/O
# =============================================================================
# Control-plane traffic runs over one DB-API connection. Every statement binds
# its values; none is interpolated into SQL text. S3 listing uses the job role.


def split_s3_uri(s3_uri: str) -> tuple[str, str]:
    """Splits "s3://bucket/some/prefix" into ("bucket", "some/prefix")."""
    without_scheme = s3_uri[len("s3://") :]
    bucket, separator, prefix = without_scheme.partition("/")
    if separator != "/" or not bucket or not prefix:
        raise ValueError(
            f"SOURCE_S3_PATH must be s3://bucket/prefix, got {s3_uri!r}."
        )
    return bucket, prefix


def list_s3_objects(bucket: str, prefix: str) -> list[dict[str, Any]]:
    """Every object under an S3 prefix, paginated, retried as one unit."""

    def list_objects() -> list[dict[str, Any]]:
        paginator = s3_client.get_paginator("list_objects_v2")
        return [
            s3_object
            for page in paginator.paginate(Bucket=bucket, Prefix=prefix)
            for s3_object in page.get("Contents", [])
        ]

    return execute_with_retry(
        list_objects,
        description=f"list s3://{bucket}/{prefix}",
        logger=log_validation,
    )


def convert_private_key_to_der(pem_private_key: str) -> bytes:
    """Converts a PEM private key into DER bytes for key-pair authentication."""
    private_key = serialization.load_pem_private_key(
        pem_private_key.encode("utf-8"), password=None, backend=default_backend()
    )
    return private_key.private_bytes(
        encoding=serialization.Encoding.DER,
        format=serialization.PrivateFormat.PKCS8,
        encryption_algorithm=serialization.NoEncryption(),
    )


def fetch_glue_connection_details(connection_name: str) -> tuple[dict[str, Any], str]:
    """
    A Glue connection's ConnectionProperties and the ID of the Secrets Manager
    secret holding its credentials.
    """
    connection = glue_client.get_connection(Name=connection_name)["Connection"]
    properties = connection.get("ConnectionProperties") or {}
    authentication = connection.get("AuthenticationConfiguration") or {}
    return properties, authentication.get("SecretArn") or properties["SECRET_ID"]


def fetch_secret_payload(secret_id: str) -> dict[str, Any]:
    """The JSON body of a Secrets Manager secret, as a dict."""
    return json.loads(
        secrets_manager_client.get_secret_value(SecretId=secret_id)["SecretString"]
    )


def build_snowflake_connection_properties() -> dict[str, Any]:
    """
    DB-API connection properties from the --SNOWFLAKE_CONNECTION Glue
    connection and its KEY_PAIR secret. The values are never logged.
    """
    connection_properties, secret_id = fetch_glue_connection_details(
        RUNTIME.snowflake_connection
    )

    def read_property(name: str) -> str | None:
        return connection_properties.get(name.upper()) or connection_properties.get(
            name.capitalize()
        )

    secret = fetch_secret_payload(secret_id)
    return {
        "user": secret["sfUser"],
        "account": read_property("host").replace(".snowflakecomputing.com", ""),
        "warehouse": read_property("warehouse"),
        "database": read_property("database"),
        "schema": read_property("schema"),
        "private_key": convert_private_key_to_der(secret["pem_private_key"]),
    }


class SnowflakeSessionState:
    """The job's cached DB-API connection; None until first use."""

    def __init__(self) -> None:
        self.connection: Any | None = None


SNOWFLAKE_SESSION = SnowflakeSessionState()


def get_snowflake_connection() -> Any:
    """Returns the cached DB-API connection, opening it on first use."""
    if SNOWFLAKE_SESSION.connection is None:
        properties = execute_with_retry(
            build_snowflake_connection_properties,
            description="fetch Snowflake connection properties (Glue/Secrets Manager)",
            logger=log_snowflake,
        )
        SNOWFLAKE_SESSION.connection = execute_with_retry(
            snowflake.connector.connect,
            **properties,
            description="Snowflake DB-API connect",
            logger=log_snowflake,
        )
    return SNOWFLAKE_SESSION.connection


def close_snowflake_connection() -> None:
    """Closes and forgets the cached connection; a failed close is only logged."""
    connection, SNOWFLAKE_SESSION.connection = SNOWFLAKE_SESSION.connection, None
    if connection is None:
        return
    try:
        connection.close()
    except Exception as exc:  # noqa: BLE001 -- a failed close is not actionable
        log_snowflake.warning("Error closing Snowflake connection: %s", exc)


@contextlib.contextmanager
def open_dbapi_cursor() -> Generator[tuple[Any, Any], None, None]:
    """
    Yields (connection, cursor) and always closes the cursor. On a transient
    error the connection is dropped too, so the caller's retry reconnects.
    """
    connection = get_snowflake_connection()
    cursor = connection.cursor()
    try:
        yield connection, cursor
    except Exception as exc:
        if is_transient_error(exc):
            close_snowflake_connection()
        raise
    finally:
        with contextlib.suppress(Exception):
            cursor.close()


def fetch_rows_as_dicts(
    query: str, params: Sequence[Any], description: str
) -> list[dict[str, Any]]:
    """Runs a parameterised query and returns rows keyed by column name."""

    def fetch() -> list[dict[str, Any]]:
        with open_dbapi_cursor() as handles:
            cursor = handles[1]
            cursor.execute(query, tuple(params))
            columns = [column[0] for column in cursor.description]
            return [dict(zip(columns, values)) for values in cursor.fetchall()]

    return execute_with_retry(fetch, description=description, logger=log_metadata)


def execute_parameterised_write(
    sql: str, params: Sequence[Any], description: str
) -> None:
    """Runs one parameterised write, commits it, and retries transient errors."""

    def write() -> None:
        with open_dbapi_cursor() as (connection, cursor):
            cursor.execute(sql, tuple(params))
            connection.commit()

    execute_with_retry(write, description=description, logger=log_snowflake)


def fetch_next_validation_log_id() -> int:
    """Next value of VALIDATION_LOG_SEQUENCE."""
    rows = fetch_rows_as_dicts(
        f"SELECT {VALIDATION_LOG_SEQUENCE}.NEXTVAL AS NEXT_ID",
        (),
        description="fetch next VALIDATION_LOG_ID",
    )
    return int(rows[0]["NEXT_ID"])


PK_COLLISION_MARKERS: tuple[str, ...] = ("already exists", "duplicate key")


def is_own_committed_insert(row: dict[str, Any]) -> bool:
    """
    True when the row already stored under VALIDATION_LOG_ID is this insert:
    the INSERT committed, the acknowledgement was lost, and the retry collided
    with its own row.
    """
    stored = fetch_rows_as_dicts(
        f"SELECT {', '.join(INSERT_IDENTITY_COLUMNS)} FROM {VALIDATION_LOG_TABLE} "
        "WHERE VALIDATION_LOG_ID = %s",
        (row["VALIDATION_LOG_ID"],),
        description=f"{VALIDATION_LOG_TABLE} collision check",
    )
    return bool(stored) and all(
        stored[0][column] == row[column] for column in INSERT_IDENTITY_COLUMNS
    )


def insert_log_row(row: dict[str, Any]) -> int:
    """
    Inserts one OBJECT_VALIDATION_LOG row and returns the VALIDATION_LOG_ID
    that landed. On a primary-key collision that is not this insert's own
    committed row, a fresh NEXTVAL is drawn and the insert retried.
    """
    placeholders = ", ".join(["%s"] * len(VALIDATION_LOG_COLUMNS))
    insert_sql = (
        f"INSERT INTO {VALIDATION_LOG_TABLE} ({', '.join(VALIDATION_LOG_COLUMNS)}) "
        f"VALUES ({placeholders})"
    )
    row["VALIDATION_LOG_ID"] = to_decimal(fetch_next_validation_log_id())

    for attempt in range(1, MAX_LOG_INSERT_ATTEMPTS + 1):
        try:
            execute_parameterised_write(
                insert_sql,
                [row[column] for column in VALIDATION_LOG_COLUMNS],
                description=f"insert into {VALIDATION_LOG_TABLE}",
            )
            break
        except snowflake.connector.errors.Error as exc:
            message = str(exc).lower()
            if not any(marker in message for marker in PK_COLLISION_MARKERS):
                raise
            if is_own_committed_insert(row):
                break
            if attempt >= MAX_LOG_INSERT_ATTEMPTS:
                raise
            log_snowflake.warning(
                "Primary key collision inserting into %s (VALIDATION_LOG_ID=%s), "
                "attempt %s/%s.",
                VALIDATION_LOG_TABLE,
                row["VALIDATION_LOG_ID"],
                attempt,
                MAX_LOG_INSERT_ATTEMPTS,
            )
            row["VALIDATION_LOG_ID"] = to_decimal(fetch_next_validation_log_id())

    log_audit.info("%s row inserted. STATUS=%s", VALIDATION_LOG_TABLE, row["STATUS"])
    return int(row["VALIDATION_LOG_ID"])


# =============================================================================
# 5. AUDIT LOGGING
# =============================================================================
# Each rule gets one OBJECT_VALIDATION_LOG row: INSERTed as STARTED, then
# UPDATEd by VALIDATION_LOG_ID. JOB_LOG_ID and OBJECT_LOG_ID stay NULL because
# ingestion has not run. Audit writes never fail the rule they report on.


class ValidationResult(NamedTuple):
    """What one file-freshness check concluded."""

    status: str
    expected_value: Any
    actual_value: Any
    message: str
    details: dict[str, Any]


def run_guarded(
    description: str, func: Callable[..., Any], *args: Any, **kwargs: Any
) -> Any:
    """
    Runs a side-effect call that must never fail what it reports on, returning
    its result, or None (after logging) if it raised.
    """
    try:
        return func(*args, **kwargs)
    except Exception:
        log_audit.exception("Could not %s.", description)
        return None


def build_effective_params(rule: dict[str, Any]) -> dict[str, Any]:
    """The settings this rule execution actually used, for EFFECTIVE_PARAMS."""
    return {
        "VALIDATION_STAGE": rule.get("VALIDATION_STAGE"),
        "VALIDATION_TYPE": rule.get("VALIDATION_TYPE"),
        "VALIDATION_NAME": rule.get("VALIDATION_NAME"),
        "VALIDATION_PARAMS": rule.get("VALIDATION_PARAMS"),
        "COLUMN_NAME": rule.get("COLUMN_NAME"),
        "SOURCE_NAME": rule.get("SOURCE_NAME"),
        "SOURCE_DB": rule.get("SOURCE_DB"),
        "SOURCE_S3_PATH": rule.get("SOURCE_S3_PATH"),
        "IS_CRITICAL": rule.get("IS_CRITICAL"),
        "RUN_FREQUENCY": rule.get("RUN_FREQUENCY"),
        "REFERENCE_TIME": RUN_START,
    }


def build_validation_log_row(
    rule: dict[str, Any], status: str, message: str, start_time: datetime
) -> dict[str, Any]:
    """An OBJECT_VALIDATION_LOG row. The ingestion keys are NULL on purpose."""
    return {
        "VALIDATION_LOG_ID": None,
        "VALIDATION_ID": rule["VALIDATION_ID"],
        "OBJECT_ID": rule["OBJECT_ID"],
        "JOB_LOG_ID": None,
        "OBJECT_LOG_ID": None,
        "LAYER": rule["LAYER"],
        "SOURCE_NAME": rule.get("SOURCE_NAME"),
        "EXPECTED_VALUE": None,
        "ACTUAL_VALUE": None,
        "STATUS": status,
        "MESSAGE": message,
        "EFFECTIVE_PARAMS": serialize_to_json(build_effective_params(rule)),
        "START_TIME": start_time,
        "END_TIME": None,
        "EXECUTION_TIME_SEC": None,
        "VALIDATION_DETAILS": None,
    }


def build_result_values(
    result: ValidationResult, start_time: datetime, end_time: datetime
) -> dict[str, Any]:
    """The columns a finished rule execution sets, in a fixed order."""
    return {
        "STATUS": result.status,
        "EXPECTED_VALUE": None
        if result.expected_value is None
        else str(result.expected_value),
        "ACTUAL_VALUE": None
        if result.actual_value is None
        else str(result.actual_value),
        "MESSAGE": result.message,
        "VALIDATION_DETAILS": serialize_to_json(result.details),
        "END_TIME": end_time,
        "EXECUTION_TIME_SEC": to_decimal(
            calculate_elapsed_seconds(start_time, end_time)
        ),
    }


def insert_validation_log_started(rule: dict[str, Any], start_time: datetime) -> int:
    """Inserts the STARTED row of one rule execution and returns its id."""
    return insert_log_row(
        build_validation_log_row(
            rule, VALIDATION_STATUS_STARTED, "PRE_INGESTION validation started", start_time
        )
    )


def update_validation_log_result(
    validation_log_id: int,
    result: ValidationResult,
    start_time: datetime,
    end_time: datetime,
) -> None:
    """Moves a STARTED row to its final status, by primary key."""
    values = build_result_values(result, start_time, end_time)
    assignments = ", ".join(f"{column} = %s" for column in values)
    execute_parameterised_write(
        f"UPDATE {VALIDATION_LOG_TABLE} SET {assignments} WHERE VALIDATION_LOG_ID = %s",
        [*values.values(), validation_log_id],
        description=(
            f"{VALIDATION_LOG_TABLE} update (VALIDATION_LOG_ID={validation_log_id})"
        ),
    )
    log_audit.info(
        "%s row updated. VALIDATION_LOG_ID=%s STATUS=%s",
        VALIDATION_LOG_TABLE,
        validation_log_id,
        result.status,
    )


def record_validation_outcome(
    validation_log_id: int | None,
    rule: dict[str, Any],
    result: ValidationResult,
    start_time: datetime,
    end_time: datetime,
) -> None:
    """
    Records a rule's final status: an UPDATE of its STARTED row, or a complete
    INSERT when the STARTED insert failed.
    """
    if validation_log_id is not None:
        run_guarded(
            f"update {result.status} validation log",
            update_validation_log_result,
            validation_log_id,
            result,
            start_time,
            end_time,
        )
        return

    row = build_validation_log_row(rule, result.status, result.message, start_time)
    row.update(build_result_values(result, start_time, end_time))
    run_guarded(f"write {result.status} validation log", insert_log_row, row)


# =============================================================================
# 6. METADATA READERS
# =============================================================================


def parse_validation_params(raw_params: Any | None) -> dict[str, Any]:
    """VALIDATION_PARAMS JSON text as a dict; NULL as {}."""
    if raw_params is None:
        return {}
    if isinstance(raw_params, str):
        parsed = json.loads(raw_params)
        if not isinstance(parsed, dict):
            raise ValueError("VALIDATION_PARAMS must be a JSON object.")
        return parsed
    return dict(raw_params)


def fetch_pre_ingestion_rules(source_names: Sequence[str]) -> list[dict[str, Any]]:
    """
    Every active PRE_INGESTION rule for the requested sources, in
    VALIDATION_SEQUENCE order. The source list is bound as parameters.
    Object and job rows are left-joined so a validation that points at a
    missing object is still returned and can fail the run.
    """
    source_placeholders = ", ".join(["%s"] * len(source_names))
    rows = fetch_rows_as_dicts(
        f"""
        SELECT V.VALIDATION_ID, V.OBJECT_ID, V.VALIDATION_TYPE, V.VALIDATION_NAME,
               V.VALIDATION_DESCRIPTION, V.COLUMN_NAME, V.LAYER, V.VALIDATION_PARAMS,
               V.VALIDATION_ENGINE, V.IS_CRITICAL, V.RUN_FREQUENCY,
               V.VALIDATION_SEQUENCE, V.IS_ACTIVE, V.SOURCE_NAME, V.VALIDATION_STAGE,
               O.OBJECT_ID AS CONFIG_OBJECT_ID,
               O.IS_ACTIVE AS OBJECT_IS_ACTIVE,
               O.SOURCE_S3_PATH, O.SOURCE_OBJECT_NAME,
               J.JOB_ID, J.JOB_TYPE, J.IS_ACTIVE AS JOB_IS_ACTIVE,
               J.JOB_FREQUENCY, J.SOURCE_DB, J.SOURCE_NAME AS JOB_SOURCE_NAME
        FROM {VALIDATION_CONFIG_TABLE} V
        LEFT JOIN {OBJECT_CONFIG_TABLE} O ON O.OBJECT_ID = V.OBJECT_ID
        LEFT JOIN {JOB_CONFIG_TABLE} J ON J.JOB_ID = O.JOB_ID
        WHERE V.IS_ACTIVE = TRUE
          AND V.VALIDATION_STAGE = %s
          AND V.VALIDATION_ENGINE = %s
          AND UPPER(TRIM(V.SOURCE_NAME)) IN ({source_placeholders})
        ORDER BY V.VALIDATION_SEQUENCE, V.OBJECT_ID, V.VALIDATION_ID
        """,
        (
            PRE_INGESTION_STAGE,
            GLUE_VALIDATION_ENGINE,
            *(name.upper() for name in source_names),
        ),
        description="fetch PRE_INGESTION rules",
    )
    log_metadata.info(
        "Found %s active %s rule(s) for SOURCE_NAME(s)=%s.",
        len(rows),
        PRE_INGESTION_STAGE,
        list(source_names),
    )
    return rows


def flag_is_true(value: Any) -> bool:
    """True only for a real boolean True or the text TRUE."""
    if isinstance(value, bool):
        return value
    if isinstance(value, str):
        return value.strip().upper() == "TRUE"
    return False


def pre_ingestion_metadata_violation(rule: dict[str, Any]) -> str | None:
    """
    A message when this active PRE_INGESTION row is not allowed to run.
    None when the row obeys the stage rules.
    """
    if not flag_is_true(rule.get("IS_CRITICAL")):
        return (
            f"VALIDATION_ID={rule.get('VALIDATION_ID')} OBJECT_ID={rule.get('OBJECT_ID')} "
            "is not critical. Every PRE_INGESTION validation must have IS_CRITICAL = TRUE."
        )
    column_name = rule.get("COLUMN_NAME")
    if column_name is not None and str(column_name).strip() != "":
        return (
            f"VALIDATION_ID={rule.get('VALIDATION_ID')} OBJECT_ID={rule.get('OBJECT_ID')} "
            f"sets COLUMN_NAME={column_name!r}. Column-level validations are not run "
            "before ingestion."
        )
    if rule.get("CONFIG_OBJECT_ID") is None:
        return (
            f"OBJECT_ID={rule.get('OBJECT_ID')} has no OBJECT_CONFIG row, so the source "
            "file location cannot be read from metadata."
        )
    job_source = str(rule.get("JOB_SOURCE_NAME") or "").strip().upper()
    validation_source = str(rule.get("SOURCE_NAME") or "").strip().upper()
    if job_source and validation_source and job_source != validation_source:
        return (
            f"VALIDATION_ID={rule.get('VALIDATION_ID')} SOURCE_NAME={rule.get('SOURCE_NAME')!r} "
            f"joined to JOB_ID={rule.get('JOB_ID')} SOURCE_NAME={rule.get('JOB_SOURCE_NAME')!r}. "
            "The validation row and the object's job belong to different sources."
        )
    return None


def skip_reason(rule: dict[str, Any]) -> str | None:
    """
    Why this legal rule is not part of this load. None means it should run.
    Inactive objects and non-GLUE jobs are not ingested, so they are not checked.
    """
    if not flag_is_true(rule.get("OBJECT_IS_ACTIVE")):
        return "OBJECT_CONFIG.IS_ACTIVE is not TRUE, so ingestion will not read this object."
    if rule.get("JOB_ID") is None or not flag_is_true(rule.get("JOB_IS_ACTIVE")):
        return "The object's JOB_CONFIG row is missing or inactive."
    if str(rule.get("JOB_TYPE") or "").strip().upper() != GLUE_JOB_TYPE:
        return "The object's job is not JOB_TYPE GLUE."
    frequency = str(rule.get("RUN_FREQUENCY") or "").strip().upper()
    job_frequency = str(rule.get("JOB_FREQUENCY") or "").strip().upper()
    if frequency != EVERY_RUN_FREQUENCY and frequency != job_frequency:
        return (
            f"RUN_FREQUENCY {rule.get('RUN_FREQUENCY')!r} does not match this run "
            f"(EVERY_RUN or JOB_FREQUENCY {rule.get('JOB_FREQUENCY')!r})."
        )
    return None


# =============================================================================
# 7. SOURCE FILES
# =============================================================================


class SourceFile(NamedTuple):
    """One data file under a source prefix."""

    uri: str
    last_modified: datetime
    size: int


class SourceFileListing:
    """
    The data files under one SOURCE_S3_PATH. The S3 listing runs at most once;
    every rule that shares the path reuses it. A listing error is remembered
    and raised again for each of those rules.
    """

    def __init__(self, source_path: str) -> None:
        self.source_path = source_path
        self.files: list[SourceFile] | None = None
        self.error: Exception | None = None

    def load(self) -> list[SourceFile]:
        """Lists the prefix, dropping scratch folders and empty keys."""
        if self.files is None and self.error is None:
            try:
                self.files = self.read_files()
            except Exception as exc:  # noqa: BLE001 -- re-raised to every rule
                self.error = exc
        if self.error is not None:
            raise self.error
        return self.files

    def read_files(self) -> list[SourceFile]:
        """The S3 call behind load()."""
        bucket, prefix = split_s3_uri(self.source_path)
        files: list[SourceFile] = []
        for s3_object in list_s3_objects(bucket, prefix):
            key = s3_object["Key"]
            relative = key[len(prefix) :] if key.startswith(prefix) else key
            parts = [part for part in relative.split("/") if part]
            if any(part.startswith(TEMP_PATH_PREFIX) for part in parts):
                continue
            if key.endswith("/") or int(s3_object.get("Size") or 0) == 0:
                continue
            files.append(
                SourceFile(
                    uri=f"s3://{bucket}/{key}",
                    last_modified=as_naive_utc(s3_object["LastModified"]),
                    size=int(s3_object["Size"]),
                )
            )
        files.sort(key=lambda item: item.last_modified)
        return files


def parse_max_age_hours(params: dict[str, Any]) -> float:
    """
    VALIDATION_PARAMS.max_age_hours as a positive number of hours.
    Raises ValueError when it is missing or not a positive number.
    """
    if FRESHNESS_MAX_AGE_PARAM not in params:
        raise ValueError(
            f"VALIDATION_PARAMS.{FRESHNESS_MAX_AGE_PARAM} is required for "
            f"{SOURCE_FILE_FRESHNESS_TYPE}."
        )
    raw_age = params[FRESHNESS_MAX_AGE_PARAM]
    if isinstance(raw_age, bool) or not isinstance(raw_age, (int, float, str)):
        raise ValueError(
            f"VALIDATION_PARAMS.{FRESHNESS_MAX_AGE_PARAM} must be a positive number, "
            f"got {raw_age!r}."
        )
    max_age_hours = float(raw_age)
    if not (max_age_hours > 0) or max_age_hours == float("inf"):
        raise ValueError(
            f"VALIDATION_PARAMS.{FRESHNESS_MAX_AGE_PARAM} must be greater than 0, "
            f"got {params[FRESHNESS_MAX_AGE_PARAM]!r}."
        )
    return max_age_hours


def assess_file_freshness(
    files: Sequence[SourceFile],
    max_age_hours: float,
    reference_time: datetime,
    source_path: str,
) -> ValidationResult:
    """
    SUCCESS when the newest file was modified at or after the threshold.
    FAILED when the prefix has no data file, or the newest file is older.
    """
    threshold = reference_time - timedelta(hours=max_age_hours)
    expected = f">= {threshold} ({max_age_hours}h before {reference_time})"
    details: dict[str, Any] = {
        "SOURCE_S3_PATH": source_path,
        "FILE_COUNT": len(files),
        "MAX_AGE_HOURS": max_age_hours,
        "THRESHOLD": threshold,
    }
    if not files:
        return ValidationResult(
            VALIDATION_STATUS_FAILED,
            expected,
            None,
            f"No source file found under {source_path}.",
            details,
        )

    newest = files[-1]
    oldest = files[0]
    age_hours = (reference_time - newest.last_modified).total_seconds() / 3600
    details.update(
        {
            "NEWEST_FILE": newest.uri,
            "NEWEST_LAST_MODIFIED": newest.last_modified,
            "OLDEST_LAST_MODIFIED": oldest.last_modified,
            "AGE_HOURS": round(age_hours, 2),
        }
    )
    passed = newest.last_modified >= threshold
    return ValidationResult(
        VALIDATION_STATUS_SUCCESS if passed else VALIDATION_STATUS_FAILED,
        expected,
        newest.last_modified,
        (
            f"Newest source file was modified at {newest.last_modified} "
            f"({age_hours:.1f}h before this run), "
            + (
                f"within the {max_age_hours}h window."
                if passed
                else f"older than the {max_age_hours}h window."
            )
        ),
        details,
    )


def rule_context(rule: dict[str, Any]) -> dict[str, Any]:
    """Identity fields copied onto every result so the log row is traceable."""
    return {
        "VALIDATION_STAGE": rule.get("VALIDATION_STAGE"),
        "VALIDATION_TYPE": rule.get("VALIDATION_TYPE"),
        "VALIDATION_ID": rule.get("VALIDATION_ID"),
        "OBJECT_ID": rule.get("OBJECT_ID"),
        "SOURCE_NAME": rule.get("SOURCE_NAME"),
        "SOURCE_DB": rule.get("SOURCE_DB"),
        "SOURCE_S3_PATH": rule.get("SOURCE_S3_PATH"),
        "COLUMN_NAME": rule.get("COLUMN_NAME"),
    }


def error_message_result(message: str, rule: dict[str, Any]) -> ValidationResult:
    """An ERROR result that did not come from an exception."""
    return ValidationResult(
        VALIDATION_STATUS_ERROR, None, None, message, rule_context(rule)
    )


def source_file_reader_problem(rule: dict[str, Any]) -> str | None:
    """
    Why this object has no source file to check. None when the job's reader is
    S3 and OBJECT_CONFIG.SOURCE_S3_PATH is set.

    JOB_CONFIG.SOURCE_DB is the reader ingestion uses. S3 reads the prefix.
    Every other reader reads SOURCE_QUERY and never opens SOURCE_S3_PATH, so a
    filled-in path does not make the object a file source.
    """
    source_db = str(rule.get("SOURCE_DB") or "").strip().upper()
    source_path = rule.get("SOURCE_S3_PATH")
    has_path = isinstance(source_path, str) and bool(source_path.strip())
    if source_db == S3_SOURCE_DB:
        if has_path:
            return None
        return (
            f"OBJECT_ID={rule.get('OBJECT_ID')} JOB_ID={rule.get('JOB_ID')} "
            f"reads files (JOB_CONFIG.SOURCE_DB = {S3_SOURCE_DB!r}) but "
            "OBJECT_CONFIG.SOURCE_S3_PATH is empty, so the file prefix is not in metadata."
        )
    shown = source_db or "(blank)"
    if has_path:
        path_text = (
            f"OBJECT_CONFIG.SOURCE_S3_PATH is {source_path.strip()!r}. "
            "Ingestion does not read that prefix for this reader."
        )
    else:
        path_text = "OBJECT_CONFIG.SOURCE_S3_PATH is empty."
    return (
        f"OBJECT_ID={rule.get('OBJECT_ID')} JOB_ID={rule.get('JOB_ID')} "
        f"is read with JOB_CONFIG.SOURCE_DB = {shown!r}. "
        "That column selects the ingestion reader. "
        f"{S3_SOURCE_DB!r} reads the files under OBJECT_CONFIG.SOURCE_S3_PATH. "
        "Any other value reads SOURCE_QUERY and has no source file to check. "
        f"{path_text}"
    )


def execute_source_file_freshness(
    rule: dict[str, Any], listings: dict[str, Any]
) -> ValidationResult:
    """
    Compare the newest source file's last-modified time with max_age_hours
    from this rule's VALIDATION_PARAMS. The prefix is OBJECT_CONFIG.SOURCE_S3_PATH,
    and only a job whose SOURCE_DB is S3 reads that prefix.
    """
    problem = source_file_reader_problem(rule)
    if problem:
        return error_message_result(problem, rule)

    path = rule["SOURCE_S3_PATH"].strip()
    listing = listings.get(path)
    if listing is None:
        listing = SourceFileListing(path)
        listings[path] = listing
    max_age_hours = parse_max_age_hours(rule["VALIDATION_PARAMS"])
    result = assess_file_freshness(
        listing.load(), max_age_hours, RUN_START, path
    )
    result.details.update(rule_context(rule))
    return result


# VALIDATION_TYPE from metadata selects the function. Adding a source does not
# add an entry. Adding a new PRE_INGESTION check does.
VALIDATION_HANDLERS: dict[str, Callable[[dict[str, Any], dict[str, Any]], ValidationResult]] = {
    SOURCE_FILE_FRESHNESS_TYPE: execute_source_file_freshness,
}


def active_glue_object(row: dict[str, Any]) -> bool:
    """True when this joined row is an active object on an active GLUE job."""
    return (
        row.get("CONFIG_OBJECT_ID") is not None
        and flag_is_true(row.get("OBJECT_IS_ACTIVE"))
        and row.get("JOB_ID") is not None
        and flag_is_true(row.get("JOB_IS_ACTIVE"))
        and str(row.get("JOB_TYPE") or "").strip().upper() == GLUE_JOB_TYPE
    )


def resolve_joined_rows(rows: Sequence[dict[str, Any]]) -> list[dict[str, Any]]:
    """
    One validation id must match one object and one job. Extra inactive object
    rows are ignored. Two active GLUE jobs for the same validation are kept as
    one row marked ambiguous, so the check does not run against a guessed job.
    """
    grouped: dict[Any, list[dict[str, Any]]] = {}
    order: list[Any] = []
    for row in rows:
        key = row.get("VALIDATION_ID")
        if key not in grouped:
            order.append(key)
            grouped[key] = []
        grouped[key].append(row)

    resolved: list[dict[str, Any]] = []
    for key in order:
        group = grouped[key]
        active = [row for row in group if active_glue_object(row)]
        if len(active) > 1:
            chosen = dict(active[0])
            chosen["_JOIN_AMBIGUOUS"] = True
            chosen["_JOIN_MATCHES"] = [
                {
                    "JOB_ID": row.get("JOB_ID"),
                    "SOURCE_DB": row.get("SOURCE_DB"),
                    "SOURCE_S3_PATH": row.get("SOURCE_S3_PATH"),
                    "JOB_SOURCE_NAME": row.get("JOB_SOURCE_NAME"),
                }
                for row in active
            ]
            resolved.append(chosen)
            continue
        resolved.append(active[0] if active else group[0])
    return resolved


def evaluate_rule(
    rule: dict[str, Any], listings: dict[str, Any]
) -> tuple[ValidationResult | None, str | None]:
    """
    Decide one rule. Returns (result, None) to log and count, or (None, reason)
    when the rule is not part of this load.
    """
    if rule.get("_JOIN_AMBIGUOUS"):
        return error_message_result(
            f"VALIDATION_ID={rule.get('VALIDATION_ID')} OBJECT_ID={rule.get('OBJECT_ID')} "
            f"joined to {len(rule.get('_JOIN_MATCHES') or [])} active jobs. "
            "One validation must match one object and one job. "
            f"Matches: {rule.get('_JOIN_MATCHES')}.",
            rule,
        ), None
    violation = pre_ingestion_metadata_violation(rule)
    if violation:
        return error_message_result(violation, rule), None
    reason = skip_reason(rule)
    if reason:
        return None, reason
    validation_type = str(rule.get("VALIDATION_TYPE") or "").strip()
    handler = VALIDATION_HANDLERS.get(validation_type)
    if handler is None:
        known = ", ".join(sorted(VALIDATION_HANDLERS)) or "(none)"
        return error_message_result(
            f"VALIDATION_TYPE {validation_type!r} has no PRE_INGESTION handler. "
            f"Handlers exist for: {known}.",
            rule,
        ), None
    return handler(rule, listings), None


# =============================================================================
# 8. ORCHESTRATION
# =============================================================================


def build_error_result(exc: Exception, source_path: str | None) -> ValidationResult:
    """The ERROR result of a check that raised, with the native error text."""
    return ValidationResult(
        VALIDATION_STATUS_ERROR,
        None,
        None,
        f"{type(exc).__name__}: {exc}",
        {"SOURCE_S3_PATH": source_path, "ERROR_TYPE": type(exc).__name__},
    )


def execute_rule(
    rule: dict[str, Any], listings: dict[str, Any]
) -> ValidationResult | None:
    """
    Runs one rule with STARTED -> final-status logging. Returns None when the
    rule is not part of this load. Any returned non-SUCCESS stops ingestion.
    """
    start_time = utc_now()
    set_log_context(JOB_ID=rule.get("JOB_ID"), object_id=rule.get("OBJECT_ID"))
    set_log_context(validation_id=rule.get("VALIDATION_ID"))
    try:
        try:
            # Parsed before the STARTED row so EFFECTIVE_PARAMS stores the
            # object, not a second encoding of the JSON text.
            rule["VALIDATION_PARAMS"] = parse_validation_params(
                rule.get("VALIDATION_PARAMS")
            )
            result, reason = evaluate_rule(rule, listings)
        except Exception as exc:  # noqa: BLE001 -- bad parameters or S3 are ERROR
            if not isinstance(rule.get("VALIDATION_PARAMS"), dict):
                rule["VALIDATION_PARAMS"] = {}
            log_validation.exception("PRE_INGESTION rule raised.")
            result = build_error_result(exc, rule.get("SOURCE_S3_PATH"))
            result.details.update(rule_context(rule))
            reason = None

        if result is None:
            log_validation.info(
                "Skipping VALIDATION_ID=%s OBJECT_ID=%s SOURCE_NAME=%s: %s",
                rule.get("VALIDATION_ID"),
                rule.get("OBJECT_ID"),
                rule.get("SOURCE_NAME"),
                reason,
            )
            return None

        validation_log_id = run_guarded(
            "write STARTED validation log",
            insert_validation_log_started,
            rule,
            start_time,
        )
        end_time = utc_now()
        record_validation_outcome(
            validation_log_id, rule, result, start_time, end_time
        )
        log_execution_outcome(
            log_validation,
            "PRE_INGESTION",
            result.status,
            start_time,
            end_time,
            TYPE=rule.get("VALIDATION_TYPE"),
            OBJECT=rule.get("SOURCE_OBJECT_NAME"),
            SOURCE=rule.get("SOURCE_NAME"),
            EXPECTED=result.expected_value,
            ACTUAL=result.actual_value,
        )
        return result
    finally:
        clear_log_context("validation_id", "object_id", "JOB_ID")


def execute_pre_ingestion_run(source_names: Sequence[str]) -> None:
    """
    Runs every applicable PRE_INGESTION rule. Raises once, after the last rule,
    when any rule did not pass. Every PRE_INGESTION rule is critical, so a
    FAILED or ERROR result stops ingestion.
    """
    rules = resolve_joined_rows(fetch_pre_ingestion_rules(source_names))
    if not rules:
        log_validation.warning(
            "No active %s rule matched SOURCE_NAME(s)=%s. Ingestion is not blocked.",
            PRE_INGESTION_STAGE,
            list(source_names),
        )
        return

    listings: dict[str, Any] = {}
    failures: list[str] = []
    for rule in rules:
        result = execute_rule(rule, listings)
        if result is not None and result.status != VALIDATION_STATUS_SUCCESS:
            failures.append(
                f"SOURCE_NAME={rule.get('SOURCE_NAME')} OBJECT_ID={rule.get('OBJECT_ID')} "
                f"VALIDATION_ID={rule.get('VALIDATION_ID')} "
                f"{rule.get('VALIDATION_TYPE')} {result.status}: {result.message}"
            )

    if failures:
        raise RuntimeError(
            f"{len(failures)} PRE_INGESTION validation(s) did not pass: "
            + " | ".join(failures)
        )


# =============================================================================
# 9. ENTRY POINT
# =============================================================================


class JobArguments(NamedTuple):
    """The parsed Glue job arguments."""

    raw: dict[str, str]
    job_name: str
    snowflake_connection: str
    source_names: list[str]


def resolve_job_arguments(argv: list[str]) -> JobArguments:
    """
    Reads the Glue job arguments. --SOURCE_NAME is split on commas the same
    way ingestion splits it. A blank list cannot be checked.
    """
    args: dict[str, str] = getResolvedOptions(
        argv, ["JOB_NAME", "SNOWFLAKE_CONNECTION", "SOURCE_NAME"]
    )
    source_names = split_comma_list(args["SOURCE_NAME"])
    if not source_names:
        raise ValueError("--SOURCE_NAME must name at least one source.")
    return JobArguments(
        raw=args,
        job_name=args["JOB_NAME"],
        snowflake_connection=args["SNOWFLAKE_CONNECTION"].strip(),
        source_names=source_names,
    )


def start_file_freshness_run() -> None:
    """Resolves the arguments, starts the Glue job and checks file freshness."""
    job_arguments = resolve_job_arguments(sys.argv)
    RUNTIME.snowflake_connection = job_arguments.snowflake_connection

    glue_context = GlueContext(SparkContext.getOrCreate())
    glue_job = Job(glue_context)
    glue_job.init(job_arguments.job_name, job_arguments.raw)

    set_log_context(run_id=generate_run_id())
    log_main.info(
        "PRE_INGESTION validation starting. JOB_NAME=%s SOURCE_NAME(s)=%s REFERENCE_TIME=%s",
        job_arguments.job_name,
        job_arguments.source_names,
        RUN_START,
    )
    try:
        execute_pre_ingestion_run(job_arguments.source_names)
    finally:
        glue_job.commit()
        close_snowflake_connection()


def main() -> None:
    """
    Glue entry point. Logs the closing line, with the traceback on failure,
    then re-raises so Glue marks the run FAILED and ingestion is not started.
    """
    try:
        start_file_freshness_run()
    except Exception:
        log_execution_outcome(
            log_main, "PRE_INGESTION run", "FAILED", RUN_START, utc_now()
        )
        raise
    log_execution_outcome(
        log_main, "PRE_INGESTION run", "SUCCESS", RUN_START, utc_now()
    )


if __name__ == "__main__":
    main()
