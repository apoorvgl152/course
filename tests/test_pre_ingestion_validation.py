"""
Checks for the PRE_INGESTION Glue job that do not need Snowflake, S3, or Glue.

The course environment does not install those libraries, so this file puts
stand-ins in place before it imports the job. Run it with:

    python tests/test_pre_ingestion_validation.py
"""

from __future__ import annotations

import sys
import types
from datetime import datetime, timedelta
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))


def _module(name: str) -> types.ModuleType:
    module = types.ModuleType(name)
    sys.modules[name] = module
    return module


def _install_stubs() -> None:
    awsglue = _module("awsglue")
    utils = _module("awsglue.utils")
    utils.getResolvedOptions = lambda argv, options: {}
    context = _module("awsglue.context")

    class GlueContext:
        def __init__(self, spark_context):
            self.spark_context = spark_context

    context.GlueContext = GlueContext
    job_module = _module("awsglue.job")

    class Job:
        def __init__(self, glue_context):
            self.glue_context = glue_context

        def init(self, name, args):
            return None

        def commit(self):
            return None

    job_module.Job = Job
    awsglue.utils = utils
    awsglue.context = context
    awsglue.job = job_module

    pyspark = _module("pyspark")
    spark_context = _module("pyspark.context")

    class SparkContext:
        @staticmethod
        def getOrCreate():
            return object()

    spark_context.SparkContext = SparkContext
    pyspark.context = spark_context

    boto3 = _module("boto3")
    boto3.client = lambda name: None

    botocore = _module("botocore")
    exceptions = _module("botocore.exceptions")

    class ClientError(Exception):
        pass

    class ConnectTimeoutError(Exception):
        pass

    class EndpointConnectionError(Exception):
        pass

    class ReadTimeoutError(Exception):
        pass

    exceptions.ClientError = ClientError
    exceptions.ConnectTimeoutError = ConnectTimeoutError
    exceptions.EndpointConnectionError = EndpointConnectionError
    exceptions.ReadTimeoutError = ReadTimeoutError
    botocore.exceptions = exceptions

    cryptography = _module("cryptography")
    hazmat = _module("cryptography.hazmat")
    backends = _module("cryptography.hazmat.backends")
    backends.default_backend = lambda: None
    primitives = _module("cryptography.hazmat.primitives")
    serialization = _module("cryptography.hazmat.primitives.serialization")

    class Encoding:
        PEM = "PEM"

    class PublicFormat:
        SubjectPublicKeyInfo = "SubjectPublicKeyInfo"

    serialization.Encoding = Encoding
    serialization.PublicFormat = PublicFormat
    serialization.load_pem_private_key = lambda *args, **kwargs: None
    primitives.serialization = serialization
    hazmat.backends = backends
    hazmat.primitives = primitives
    cryptography.hazmat = hazmat

    snowflake = _module("snowflake")
    connector = _module("snowflake.connector")
    errors = _module("snowflake.connector.errors")

    class Error(Exception):
        pass

    class OperationalError(Error):
        pass

    errors.Error = Error
    errors.OperationalError = OperationalError
    connector.errors = errors
    connector.connect = lambda **kwargs: None
    snowflake.connector = connector


_install_stubs()

import edh_glue_file_freshness as ff  # noqa: E402


REFERENCE = datetime(2026, 11, 30, 12, 0, 0)
PATH_A = "s3://landing-a/inbound/object-a/"
PATH_B = "s3://landing-b/inbound/object-b/"


class Listing:
    """A stand-in for the S3 listing. load() returns the files it was given."""

    def __init__(self, files):
        self.files = files
        self.calls = 0

    def load(self):
        self.calls += 1
        return self.files


def file_at(uri: str, when: datetime):
    return ff.SourceFile(uri=uri, last_modified=when, size=10)


def rule(**overrides):
    """One legal PRE_INGESTION SOURCE_FILE_FRESHNESS row, plus any overrides."""
    values = {
        "VALIDATION_ID": "V1",
        "OBJECT_ID": "O1",
        "VALIDATION_TYPE": ff.SOURCE_FILE_FRESHNESS_TYPE,
        "VALIDATION_NAME": "source file freshness",
        "VALIDATION_DESCRIPTION": None,
        "COLUMN_NAME": None,
        "LAYER": "S3",
        "VALIDATION_PARAMS": {"max_age_hours": 24},
        "VALIDATION_ENGINE": ff.GLUE_VALIDATION_ENGINE,
        "IS_CRITICAL": True,
        "RUN_FREQUENCY": ff.EVERY_RUN_FREQUENCY,
        "VALIDATION_SEQUENCE": 1,
        "IS_ACTIVE": True,
        "SOURCE_NAME": "SOURCE_A",
        "VALIDATION_STAGE": ff.PRE_INGESTION_STAGE,
        "CONFIG_OBJECT_ID": "O1",
        "OBJECT_IS_ACTIVE": True,
        "SOURCE_S3_PATH": PATH_A,
        "SOURCE_OBJECT_NAME": "OBJECT_A",
        "JOB_ID": "J1",
        "JOB_TYPE": ff.GLUE_JOB_TYPE,
        "JOB_IS_ACTIVE": True,
        "JOB_FREQUENCY": "DAILY",
        "SOURCE_DB": ff.S3_SOURCE_DB,
    }
    values.update(overrides)
    return values


def check(condition: bool, message: str) -> None:
    if not condition:
        raise AssertionError(message)


def test_fresh_file_uses_the_configured_window() -> None:
    """A file inside the metadata window passes. The window is the JSON value."""
    ff.RUN_START = REFERENCE
    fresh = file_at("s3://landing-a/inbound/object-a/data.parquet", REFERENCE - timedelta(hours=2))
    for hours in (24, 48, 72):
        result = ff.execute_source_file_freshness(
            rule(VALIDATION_PARAMS={"max_age_hours": hours}),
            {PATH_A: Listing([fresh])},
        )
        check(result.status == ff.VALIDATION_STATUS_SUCCESS, f"{hours}h window should pass")
        check(result.details["MAX_AGE_HOURS"] == hours, "threshold must come from metadata")
        check(result.details["VALIDATION_STAGE"] == ff.PRE_INGESTION_STAGE, "stage is recorded")


def test_file_older_than_the_configured_window_fails() -> None:
    ff.RUN_START = REFERENCE
    stale = file_at("s3://landing-a/inbound/object-a/data.parquet", REFERENCE - timedelta(hours=30))
    result = ff.execute_source_file_freshness(
        rule(VALIDATION_PARAMS={"max_age_hours": 24}),
        {PATH_A: Listing([stale])},
    )
    check(result.status == ff.VALIDATION_STATUS_FAILED, "30h old file fails a 24h window")
    check("older than the 24" in result.message, result.message)

    wider = ff.execute_source_file_freshness(
        rule(VALIDATION_PARAMS={"max_age_hours": 48}),
        {PATH_A: Listing([stale])},
    )
    check(wider.status == ff.VALIDATION_STATUS_SUCCESS, "the same file passes a 48h window")


def test_exact_threshold_passes_and_one_second_over_fails() -> None:
    ff.RUN_START = REFERENCE
    exactly = file_at("s3://landing-a/file", REFERENCE - timedelta(hours=24))
    late = file_at("s3://landing-a/file", REFERENCE - timedelta(hours=24, seconds=1))
    listing_ok = {PATH_A: Listing([exactly])}
    listing_late = {PATH_A: Listing([late])}
    ok = ff.execute_source_file_freshness(rule(), listing_ok)
    failed = ff.execute_source_file_freshness(rule(), listing_late)
    check(ok.status == ff.VALIDATION_STATUS_SUCCESS, "the boundary is inclusive")
    check(failed.status == ff.VALIDATION_STATUS_FAILED, "one second past the window fails")


def test_missing_source_file_fails() -> None:
    ff.RUN_START = REFERENCE
    result = ff.execute_source_file_freshness(rule(), {PATH_A: Listing([])})
    check(result.status == ff.VALIDATION_STATUS_FAILED, "an empty prefix fails")
    check(result.actual_value is None, "there is no file timestamp")
    check(PATH_A in result.message, result.message)


def test_missing_path_and_non_s3_source_are_errors() -> None:
    missing = ff.execute_source_file_freshness(rule(SOURCE_S3_PATH=None), {})
    other = ff.execute_source_file_freshness(rule(SOURCE_DB="ORACLE", SOURCE_S3_PATH=PATH_A), {})
    check(missing.status == ff.VALIDATION_STATUS_ERROR, "no path is an error")
    check("SOURCE_S3_PATH is empty" in missing.message, missing.message)
    check(other.status == ff.VALIDATION_STATUS_ERROR, "a query reader is an error")
    check("ORACLE" in other.message and "SOURCE_QUERY" in other.message, other.message)
    check(PATH_A in other.message, "the unused path is named in the error")


def test_query_reader_with_a_path_does_not_list_s3() -> None:
    """
    The reported row shape: object 00010001, validation 0001000104, reader
    SNOWFLAKE, and a populated SOURCE_S3_PATH. Ingestion reads SOURCE_QUERY
    for that reader and does not open the prefix, so the check is ERROR and
    does not call S3. The ids are the failing row, not values the job defaults to.
    """
    ff.RUN_START = REFERENCE
    listing = Listing([file_at("s3://landing/acct/file.dat", REFERENCE - timedelta(hours=1))])
    path = "s3://landing/acct/"
    result = ff.execute_source_file_freshness(
        rule(
            VALIDATION_ID="0001000104",
            OBJECT_ID="00010001",
            SOURCE_NAME="FISERV",
            SOURCE_DB="SNOWFLAKE",
            SOURCE_S3_PATH=path,
            JOB_SOURCE_NAME="FISERV",
            VALIDATION_PARAMS={"max_age_hours": 24},
        ),
        {path: listing},
    )
    check(result.status == ff.VALIDATION_STATUS_ERROR, result.message)
    check("SNOWFLAKE" in result.message, result.message)
    check("SOURCE_QUERY" in result.message, result.message)
    check(path in result.message, result.message)
    check(listing.calls == 0, "a query reader must not list S3")


def test_multiple_objects_and_a_shared_listing() -> None:
    """Two objects of one source. The stale one stops the run. A shared path lists once."""
    ff.RUN_START = REFERENCE
    fresh = file_at("s3://landing-a/a", REFERENCE - timedelta(hours=1))
    stale = file_at("s3://landing-b/b", REFERENCE - timedelta(hours=100))
    shared = Listing([fresh])
    rules = [
        rule(OBJECT_ID="O1", VALIDATION_ID="V1", SOURCE_S3_PATH=PATH_A),
        rule(
            OBJECT_ID="O2",
            VALIDATION_ID="V2",
            SOURCE_S3_PATH=PATH_B,
            SOURCE_OBJECT_NAME="OBJECT_B",
            VALIDATION_PARAMS={"max_age_hours": 24},
        ),
        rule(OBJECT_ID="O1", VALIDATION_ID="V3", SOURCE_S3_PATH=PATH_A),
    ]
    captured = []
    ff.fetch_pre_ingestion_rules = lambda names: rules
    ff.insert_validation_log_started = lambda rule, start: len(captured) + 1

    def record(log_id, one_rule, result, start, end):
        captured.append((one_rule["VALIDATION_ID"], result.status))

    ff.record_validation_outcome = record
    listings = {PATH_A: shared, PATH_B: Listing([stale])}
    original = ff.execute_rule

    def execute_with_fixed_listings(one_rule, ignored):
        return original(one_rule, listings)

    ff.execute_rule = execute_with_fixed_listings
    try:
        raised = False
        try:
            ff.execute_pre_ingestion_run(["SOURCE_A"])
        except RuntimeError as exc:
            raised = True
            check("V2" in str(exc), str(exc))
        check(raised, "the stale object must stop ingestion")
        check(captured == [("V1", "SUCCESS"), ("V2", "FAILED"), ("V3", "SUCCESS")], captured)
        check(shared.calls == 2, "both rules for the same path reuse the listing object")
    finally:
        ff.execute_rule = original


def test_multiple_sources_are_parameters() -> None:
    seen = {}

    def fetch(query, params, description):
        seen["query"] = query
        seen["params"] = params
        return []

    ff.fetch_rows_as_dicts = fetch
    rows = ff.fetch_pre_ingestion_rules(["source_a", "source_b"])
    check(rows == [], "an empty metadata result is an empty list")
    query = seen["query"]
    check("V.VALIDATION_STAGE = %s" in query, query)
    check("V.IS_ACTIVE = TRUE" in query, query)
    check("V.VALIDATION_TYPE" not in query.split("WHERE", 1)[1], "type is not a SQL filter")
    check("SOURCE_A" not in query and "SOURCE_B" not in query, "source names are not SQL text")
    check(seen["params"][0] == ff.PRE_INGESTION_STAGE, seen["params"])
    check(seen["params"][1] == ff.GLUE_VALIDATION_ENGINE, seen["params"])
    check(seen["params"][2:] == ("SOURCE_A", "SOURCE_B"), seen["params"])
    for column in (
        "VALIDATION_ID",
        "OBJECT_ID",
        "VALIDATION_TYPE",
        "VALIDATION_NAME",
        "VALIDATION_DESCRIPTION",
        "COLUMN_NAME",
        "LAYER",
        "VALIDATION_PARAMS",
        "VALIDATION_ENGINE",
        "IS_CRITICAL",
        "RUN_FREQUENCY",
        "VALIDATION_SEQUENCE",
        "IS_ACTIVE",
        "SOURCE_NAME",
        "VALIDATION_STAGE",
        "SOURCE_S3_PATH",
        "SOURCE_DB",
        "JOB_SOURCE_NAME",
    ):
        check(column in query, f"missing {column}")


def test_inactive_object_is_skipped_and_inactive_rules_are_not_selected() -> None:
    ff.RUN_START = REFERENCE
    captured = []
    real_fetch = ff.fetch_pre_ingestion_rules
    ff.insert_validation_log_started = lambda one_rule, start: 1
    ff.record_validation_outcome = lambda *args: captured.append(args)
    ff.fetch_pre_ingestion_rules = lambda names: [rule(OBJECT_IS_ACTIVE=False)]
    ff.execute_pre_ingestion_run(["SOURCE_A"])
    check(captured == [], "an inactive object is not executed")

    seen = {}

    def capture(query, params, description):
        seen["query"] = query
        return []

    ff.fetch_pre_ingestion_rules = real_fetch
    ff.fetch_rows_as_dicts = capture
    real_fetch(["SOURCE_A"])
    check("V.IS_ACTIVE = TRUE" in seen["query"], "inactive validation rows are filtered in SQL")


def test_no_active_rules_allows_ingestion() -> None:
    ff.fetch_pre_ingestion_rules = lambda names: []
    ff.execute_pre_ingestion_run(["SOURCE_A", "SOURCE_B"])


def test_invalid_metadata_fails_the_run() -> None:
    ff.RUN_START = REFERENCE
    cases = [
        rule(IS_CRITICAL=False),
        rule(IS_CRITICAL=None),
        rule(IS_CRITICAL="FALSE"),
        rule(COLUMN_NAME="LOAD_DATE"),
        rule(CONFIG_OBJECT_ID=None),
        rule(VALIDATION_TYPE="UNKNOWN_CHECK"),
        rule(VALIDATION_PARAMS="not-json"),
        rule(VALIDATION_PARAMS={}),
    ]
    for one in cases:
        result, reason = None, None
        try:
            parsed = dict(one)
            parsed["VALIDATION_PARAMS"] = ff.parse_validation_params(parsed["VALIDATION_PARAMS"])
            result, reason = ff.evaluate_rule(parsed, {PATH_A: Listing([])})
        except Exception as exc:  # noqa: BLE001 -- bad JSON is this rule's ERROR
            parsed = dict(one)
            parsed["VALIDATION_PARAMS"] = {}
            result = ff.build_error_result(exc, parsed.get("SOURCE_S3_PATH"))
        check(reason is None, f"invalid metadata must not be skipped: {one['VALIDATION_ID']}")
        check(result is not None and result.status == ff.VALIDATION_STATUS_ERROR, result)

    logged = []
    ff.fetch_pre_ingestion_rules = lambda names: [rule(IS_CRITICAL=False, VALIDATION_ID="BAD")]
    ff.insert_validation_log_started = lambda one_rule, start: 9
    ff.record_validation_outcome = lambda *args: logged.append(args[2].status)
    raised = False
    try:
        ff.execute_pre_ingestion_run(["SOURCE_A"])
    except RuntimeError as exc:
        raised = True
        check("BAD" in str(exc), str(exc))
        check("not critical" in str(exc), str(exc))
    check(raised, "invalid PRE_INGESTION metadata stops ingestion")
    check(logged == [ff.VALIDATION_STATUS_ERROR], logged)


def test_snowflake_connection_failure_stops_the_job() -> None:
    def fail(names):
        raise ff.snowflake.connector.errors.OperationalError("metadata connection failed")

    ff.fetch_pre_ingestion_rules = fail
    try:
        ff.execute_pre_ingestion_run(["SOURCE_A"])
    except ff.snowflake.connector.errors.OperationalError as exc:
        check("metadata connection failed" in str(exc), str(exc))
    else:
        raise AssertionError("a metadata connection failure must propagate")


def test_critical_failure_prevents_ingestion() -> None:
    ff.RUN_START = REFERENCE
    stale = file_at("s3://landing-a/a", REFERENCE - timedelta(hours=30))
    ff.fetch_pre_ingestion_rules = lambda names: [rule()]
    ff.insert_validation_log_started = lambda one_rule, start: 1
    ff.record_validation_outcome = lambda *args: None
    original = ff.execute_rule

    def execute(one_rule, ignored):
        return original(one_rule, {PATH_A: Listing([stale])})

    ff.execute_rule = execute
    try:
        ff.execute_pre_ingestion_run(["SOURCE_A"])
    except RuntimeError as exc:
        check("FAILED" in str(exc), str(exc))
    else:
        raise AssertionError("a failed critical rule must raise")
    finally:
        ff.execute_rule = original


def test_duplicate_active_jobs_are_one_error() -> None:
    """Two active GLUE jobs for one validation are not guessed between."""
    ff.RUN_START = REFERENCE
    path = PATH_A
    listing = Listing([file_at("s3://landing-a/a", REFERENCE - timedelta(minutes=5))])
    snowflake_job = rule(
        VALIDATION_ID="0001000104",
        OBJECT_ID="00010001",
        JOB_ID="J-SNOW",
        SOURCE_DB="SNOWFLAKE",
        SOURCE_S3_PATH=path,
        JOB_SOURCE_NAME="SOURCE_A",
    )
    file_job = rule(
        VALIDATION_ID="0001000104",
        OBJECT_ID="00010001",
        JOB_ID="J-S3",
        SOURCE_DB=ff.S3_SOURCE_DB,
        SOURCE_S3_PATH=path,
        JOB_SOURCE_NAME="SOURCE_A",
    )
    logged = []
    ff.fetch_pre_ingestion_rules = lambda names: [snowflake_job, file_job]
    ff.insert_validation_log_started = lambda one_rule, start: 1
    ff.record_validation_outcome = lambda *args: logged.append(args[2].status)
    try:
        ff.execute_pre_ingestion_run(["SOURCE_A"])
    except RuntimeError as exc:
        check("2 active jobs" in str(exc), str(exc))
        check("J-SNOW" in str(exc) and "J-S3" in str(exc), str(exc))
    else:
        raise AssertionError("an ambiguous job join must stop ingestion")
    check(logged == [ff.VALIDATION_STATUS_ERROR], logged)
    check(listing.calls == 0, "an ambiguous join must not list S3")


def test_source_name_mismatch_is_invalid_metadata() -> None:
    result, reason = ff.evaluate_rule(
        rule(SOURCE_NAME="SOURCE_A", JOB_SOURCE_NAME="OTHER"), {}
    )
    check(reason is None, reason)
    check(result is not None and result.status == ff.VALIDATION_STATUS_ERROR, result)
    check("different sources" in result.message, result.message)


def test_frequency_mismatch_is_skipped() -> None:
    result, reason = ff.evaluate_rule(
        rule(RUN_FREQUENCY="WEEKLY", JOB_FREQUENCY="DAILY"), {}
    )
    check(result is None, "a different frequency is not a failure")
    check(reason is not None and "WEEKLY" in reason, reason)


def test_script_has_no_business_literals() -> None:
    source = open(ff.__file__, encoding="utf-8").read()
    for literal in ("FISERV", "LMS", "ACCTCALCVAR", "0001000104", "00010001"):
        check(literal not in source, f"{literal} is hardcoded")
    check("max_age_hours" in source, "the parameter name is read from metadata")


def main() -> None:
    originals = {
        name: getattr(ff, name)
        for name in (
            "fetch_pre_ingestion_rules",
            "fetch_rows_as_dicts",
            "insert_validation_log_started",
            "record_validation_outcome",
            "execute_rule",
            "RUN_START",
        )
    }
    tests = [
        test_fresh_file_uses_the_configured_window,
        test_file_older_than_the_configured_window_fails,
        test_exact_threshold_passes_and_one_second_over_fails,
        test_missing_source_file_fails,
        test_missing_path_and_non_s3_source_are_errors,
        test_query_reader_with_a_path_does_not_list_s3,
        test_multiple_objects_and_a_shared_listing,
        test_multiple_sources_are_parameters,
        test_inactive_object_is_skipped_and_inactive_rules_are_not_selected,
        test_no_active_rules_allows_ingestion,
        test_invalid_metadata_fails_the_run,
        test_snowflake_connection_failure_stops_the_job,
        test_critical_failure_prevents_ingestion,
        test_duplicate_active_jobs_are_one_error,
        test_source_name_mismatch_is_invalid_metadata,
        test_frequency_mismatch_is_skipped,
        test_script_has_no_business_literals,
    ]
    for test in tests:
        try:
            test()
            print(f"passed {test.__name__}")
        finally:
            for name, value in originals.items():
                setattr(ff, name, value)
    print(f"{len(tests)} checks passed")


if __name__ == "__main__":
    main()
