# FDIC371 Gold model, macro fix, and automation assessment

This note separates four kinds of statement:

- **Confirmed.** Seen in the implementation note or produced by a local check.
- **Implemented here.** Code in this folder. Not run on Snowflake.
- **Pending.** Named by the tracker and not done.
- **Decision.** Needs the lead. Not chosen silently.

There is no Snowflake connection in this workspace. Nothing below was executed by `SP_EXECUTE_DBT_MODELS_DYNAMIC_GOLD_TEST` or `SP_EXECUTE_DBT_MODELS_DYNAMIC_PRESENT`. Those procedure bodies are not in the supplied files.

The Informatica mapping text export for `GOLD_TXG_RPT_FDIC371_QFC_CNTRPRT_NT` was not supplied. A full as-is conversion, with every target column traced to a port, cannot be produced from the note alone.

## 1. The compilation error

Confirmed error:

```text
SQL compilation error:
Subquery containing correlated aggregate function
[MAX(SLV_VALUATION_HEDGES_CHATHAM.ETL_LOAD_DATE)]
can only appear in having or select clause
```

The aggregate Snowflake names is `MAX` of `ETL_LOAD_DATE` on the **Silver** valuation table, not on the Gold table. Snowflake allows a correlated aggregate subquery in the SELECT list or in HAVING. It does not allow it in WHERE.

A macro written like this fails at compile time, before any row is read:

```sql
where src.ETL_LOAD_DATE = (
    select max(src2.ETL_LOAD_DATE)
    from SLV_VALUATION_HEDGES_CHATHAM as src2
    where src2.CHATHAM_REFERENCE_NUMBER = src.CHATHAM_REFERENCE_NUMBER
)
```

Adding `ETL_LOAD_DATE` to the Gold table does not remove that subquery. The missing Gold column is a second problem. It can break the stored procedure's own incremental logic, and it can break a later comparison to `POSITION_ETL_LOAD_DATE` or `VALUATION_ETL_LOAD_DATE` with `invalid identifier`. It is not the error in the message above.

## 2. What the macro does now

`macros/get_latest_unprocessed_silver_records.sql`

1. `silver_max_load` computes `max(ETL_LOAD_DATE)` per business key in a grouped CTE.
2. `silver_latest` joins back to the Silver rows that carry that maximum date. Ties at the same maximum date are kept. No extra sort was invented.
3. When `apply_target_filter` is true and the dbt run is incremental, `target_max_load` computes `max` of the named Gold column per business key, then left-joins it.
4. A Silver row is kept when the Gold key is absent or its Gold date is null, or when `Silver.ETL_LOAD_DATE` is strictly greater than the Gold maximum.

An empty Gold table produces no watermark rows. The left join leaves the watermark null, so every latest Silver row is returned. A missing Gold table is not queried: dbt's `is_incremental()` is false on the first build, and the target CTE is omitted.

The comparison uses `>`, so a Silver load whose date equals the date already stored is not appended again. A later load for the same key is appended.

## 3. What the Gold model does now

`models/marts/fdic/gold_txg_rpt_fdic371_qfc_cntrprt_nt.sql`

- Materialization: incremental, strategy `append`, schema `GOLD`, alias `GOLD_TXG_RPT_FDIC371_QFC_CNTRPRT_NT`.
- Each source calls the macro with `apply_target_filter=false`, so each CTE is the latest Silver row per key and is not filtered on its own.
- The two CTEs are inner-joined on `CHATHAM_REFERENCE_NUMBER`. The note says the sources are joined on that column and does not say left or inner. Inner is used because both source dates are required for the two Gold date columns. **Decision:** confirm inner versus left.
- `POSITION_ETL_LOAD_DATE` and `VALUATION_ETL_LOAD_DATE` are kept.
- `ETL_LOAD_DATE` is `greatest(position date, valuation date)`, as in the note.
- After the join, one watermark CTE on the Gold table drops a row only when **both** source dates are already stored and neither is newer. A newer date on either source appends a new Gold row. Filtering each source before the join would drop a key that changed on only one side.

`GREATEST` in Snowflake returns null if either argument is null. That is unchanged. If a source date can be null, the common date will be null. **Decision:** leave `GREATEST` as written, or use a null-safe later-of-the-two expression.

Business columns named in the note and not selected, because the source side was not stated:

`AS_OF_DATE`, `LEGAL_ENTITY_IDENTIFIER`, `COUNTERPARTY_LGL_ENTITY_ID`, `TERMINATION_VALUE`, `CURRENT_COUNTERPARTY`, `EXECUTING_COUNTERPARTY`, `PRODUCT`, `COUNTERPARTY`.

## 4. Gold table change

The model creates these columns on a new table:

| Column | Source |
|---|---|
| `CHATHAM_REFERENCE_NUMBER` | Join key |
| `POSITION_ETL_LOAD_DATE` | Position `ETL_LOAD_DATE` |
| `VALUATION_ETL_LOAD_DATE` | Valuation `ETL_LOAD_DATE` |
| `ETL_LOAD_DATE` | `GREATEST` of the two |

If a Gold table already exists without `ETL_LOAD_DATE`, append mode will not add the column unless `on_schema_change` is set. This project does not set it. The next run against that old table needs a full refresh, or an `ALTER` reviewed against the live type. The commented `ALTER` in `analyses/verify_fdic371_gold.sql` is not approved to run.

## 5. Local checks, and what was not run

Local checks that passed:

- The macro text has no `WHERE (SELECT MAX(...))` subquery. The maximums are in grouped CTEs.
- A local engine ran the same join pattern. An empty Gold set returned the latest joined row for keys A and B. After those rows were stored, a second pass returned nothing. After a newer position date for A, only A was returned, with the new position date, the existing valuation date, and a common date of the later of the two.

Not run:

- `dbt run` against `EDH_POC_DB.SILVER` or `EDH_POC_DB.GOLD`.
- Either stored procedure. Their SQL is not in the files, so this note cannot show that they find this model, write `JOB_LOG`, or write `OBJECT_LOG`.

`dbt parse` was run for this project and is recorded in the test output for this change. Parse does not open Snowflake and does not prove the procedure.

## 6. Checklist

| No. | Activity | Status | Why |
|---|---|---|---|
| 1 | Insert `JOB_CONFIG` and `OBJECT_CONFIG` for the dbt model | Pending | No metadata rows were inserted. The real `JOB_ID` is not in the note. |
| 2 | Create the Silver tables | Blocked | `SLV_POSITIONLVL_371_CHATHAM` and `SLV_VALUATION_HEDGES_CHATHAM` are declared as sources only. |
| 3 | Add `DATE_FROM`, `DATE_TO`, `STATUS_FLAG` to Silver | Pending | Not applied to any table. |
| 4 | Reusable macro for active Silver rows | Proposed, not in use | `get_active_silver_records` exists and refuses to guess the status value. This model does not call it. |
| 5 | Gold model aligned with the load-date pattern | Implemented, not executed on Snowflake | The model and the unprocessed macro are in this folder. |
| 6 | Run the model and see the Gold table | Blocked | No Snowflake connection, and the Silver tables are not loaded. |

## 7. Recommendations

### Silver active rows

Standardise `DATE_FROM`, `DATE_TO`, and `STATUS_FLAG` only if every Silver builder can populate them. The macro should require both the status value and the as-of expression from the caller. A hard-coded `'A'` or `current_date()` would be a new business rule.

SCD Type 2 in the CRA models used `is_current_flag` plus `etl_load_date`. This note's Silver design uses `STATUS_FLAG` and a date range. Those are two contracts. Pick one per layer before both macros are used on the same table. **Decision.**

### Metadata

`OBJECT_CONFIG` should carry the dbt model name, the business keys, and the SCD or load type. The model should read that row, or a seed that is checked against it, rather than hard-code a second copy.

Incremental logic can be metadata-driven for the key and the load-date column names. The join between two Silver sources is mapping logic. Do not generate that join from a key name alone.

Logging: use a dbt macro when the model already knows its name and keys, and use the stored procedure when the procedure is the thing that starts the run and must log a failure before dbt starts. One writer should own `JOB_LOG` so the two do not double-insert. **Decision.**

`OBJECT_VALIDATION_CONFIG` can drive null checks and "source date already stored" checks. The check runs in a macro. The rule text still has to be written by a person. Results go to `OBJECT_VALIDATION_LOG`. This FDIC model does not write those logs. The procedure, if it logs, was not visible here.

### Execution

Run `dbt run --select gold_txg_rpt_fdic371_qfc_cntrprt_nt` once the Silver tables exist, then the verification SQL. Call the test procedure only after that table has `ETL_LOAD_DATE`. Call the presentation procedure only after the test procedure's log row is understood. Calling the presentation procedure twice against append mode is safe only if the second call sees the dates written by the first and appends nothing. That is the behaviour of the model. It is not proven inside the procedure.

### Questions for the lead

1. Is a common `ETL_LOAD_DATE` required on every Gold table, or only on tables the procedure increments?
2. Is `GREATEST` of the source dates the rule, including its null result when either date is null?
3. For two Silver sources, is a Gold row appended when either source date is newer? This model does that.
4. Is the join inner?
5. Which source owns each of the eight business columns listed above?
6. What value means active in `STATUS_FLAG`, and is the open `DATE_TO` null or a high date?
7. Which contract is the Silver standard: `STATUS_FLAG` plus dates, or `is_current_flag`?
8. Does the procedure or the dbt macro write `JOB_LOG` and `OBJECT_LOG`?
9. What `JOB_ID` and business keys should `OBJECT_CONFIG` store for this model?
10. Are equal `ETL_LOAD_DATE` values a replay that must be ignored, or a same-day correction that must load?

## 8. Informatica conversion self-check

The mapping export and the project settings file were not provided. The self-check for a full as-is conversion:

| Check | Result |
|---|---|
| Every target column populated or listed as unmapped | Unmapped columns are listed in section 3. They are not populated. |
| Target column order matches the export | Not met. No export. |
| Lineage for every source and lookup column | Not met. No export. |
| No unused columns | Met for the columns this model selects. |
| Every `:LKP.` call has a left join | Not applicable. No lookup was described. |
| Commented-out filters left inactive | Not applicable. No filters were described. |
| No physical schema names outside `source()` or `ref()` | Met in the model SQL. The verification analysis uses physical names on purpose, and it is not a model. |
| No extra null handling | Met. `GREATEST` is unchanged. |
| Insert-only / append, no merge | Met. `incremental_strategy='append'`. |
| Unresolved items recorded | Met. Sections 3, 7, and this table. |

## 9. Automation assessment

Two different jobs are scored separately. Code generation, run execution, and business-rule validation are not the same percentage.

Method:

- Each activity has an effort weight. The weight is a preliminary share of person-effort, not a measured timesheet. Mapping conversion, joins, SCD, and business-rule review are weighted higher because they take longer than emitting YAML.
- Each activity has an automation percentage: the share of that weight a generator or a runner can do without a person deciding what the mapping means.
- Overall = sum(weight × percentage) / sum(weight).
- These figures are preliminary until they are compared with a real conversion.

### Gold and Silver implementation lifecycle

Weights sum to 102.

| No. | Activity | Weight | Current approach | Proposed automation | Automation % | What stays manual |
|---|---|---:|---|---|---:|---|
| 1 | Read Informatica mappings and extract source-to-target detail | 5 | Partially automated | Parser already extracts ports, filters, and lookups to text | 80 | Ambiguous XML and shortcuts the parser flags |
| 2 | Convert Informatica logic to dbt SQL | 13 | Manual | Generator emits CTEs from the lineage graph; a person accepts the diff | 45 | Any port whose origin is unclear |
| 3 | Generate dbt model configuration | 3 | Manual | Emit materialization, schema, and alias from the target registry | 70 | Choosing append versus merge |
| 4 | Generate `source()` and `ref()` | 3 | Manual | Substitute names from a registry | 85 | Building the registry the first time |
| 5 | Generate joins and lookups | 8 | Manual | Emit the condition text as a left join; do not invent a join type | 55 | Inner versus left, and which lookup return port |
| 6 | Active-record macro | 4 | Manual | One macro; callers pass status and as-of | 60 | The status value and the date rule |
| 7 | SCD Type 1, Type 2, and snapshot logic | 8 | Partially automated | Macros for the patterns already written; Type 3 stays refused | 40 | Which pattern a table uses |
| 8 | Gold configuration from metadata | 4 | Manual | Read model name and load type from `OBJECT_CONFIG` at compile time | 75 | The row has to be entered |
| 9 | Business keys and SCD type from metadata | 3 | Manual | Select the columns; do not infer a key from names | 80 | Someone types the key into `OBJECT_CONFIG` |
| 10 | Logging macros or procedures | 4 | Partially automated | One macro writes the log insert; the procedure starts the run | 70 | Which component is the writer |
| 11 | Validation logic from `OBJECT_VALIDATION_CONFIG` | 5 | Manual | Runner executes stored rule types and inserts the log | 65 | Writing a new rule type |
| 12 | Snowflake types and contracts | 4 | Manual | Map NUMBER, VARCHAR2, and DATE from the target port | 70 | DATE versus TIMESTAMP_NTZ |
| 13 | Source-to-target column and type checks | 5 | Partially automated | Compare the select list to the target port list | 60 | A column that is absent on purpose |
| 14 | Check joins, expressions, lookups, and business rules | 8 | Manual | Compile and diff the SQL; do not treat a successful compile as a correct rule | 25 | The person who knows the mapping |
| 15 | Run models through the stored procedures | 4 | Partially automated | Procedure calls dbt after the model is registered | 80 | Registration and the first production call |
| 16 | Incremental loads and unprocessed rows | 6 | Partially automated | The CTE watermark macro | 70 | Equal timestamps and one-sided updates |
| 17 | Metadata execution and validation logs | 3 | Partially automated | Insert from the macro after a successful model | 85 | Reading the log when a run fails before dbt |
| 18 | File output from a dbt table | 3 | Manual | `COPY INTO` a stage after the table builds | 50 | Stage name, format, and whether a file is required |
| 19 | Unit and integration tests | 6 | Partially automated | Generate compile checks and empty-target cases; expected business rows stay hand-written | 40 | Expected results |
| 20 | Error reports and execution summaries | 3 | Manual | Collect dbt and procedure failures into one report | 75 | Deciding the operational response |

Weighted automated effort = 59.85. Overall = 59.85 / 102 = **59%**.

The other **41%** stays with a person. That is not 41% of the activities. It is 41% of the weighted effort.

Fully automatable once the inputs exist (80% or more on this scale):

- Extracting ports from a clean Informatica export.
- Substituting `source()` and `ref()` from a finished registry.
- Reading keys that are already stored in `OBJECT_CONFIG`.
- Invoking a registered model from the procedure.
- Inserting a log row after a successful model.

Only partly automatable, because someone must accept the business rule:

- Expression and lookup conversion.
- SCD pattern selection.
- Join type.
- Column-to-source assignment when the export is ambiguous.
- Validation rule design.
- Expected results for tests.

Manual even after the generator exists:

- Approving `GREATEST`, the active-status value, and DATE versus TIMESTAMP.
- Typing `OBJECT_CONFIG` business keys.
- Signing off a model whose export was incomplete.
- The first production call.

Dependencies before the 59% is real:

- Mapping exports that the parser can read.
- A source and target registry.
- Agreed Silver columns for active rows.
- `OBJECT_CONFIG` columns for model name, keys, and load type.
- One owner for `JOB_LOG`.
- A Snowflake environment where `dbt run` and the procedure are both allowed.

Phases:

1. Keep using the parser for lineage text. Do not generate SQL from a failed parse.
2. Use the watermark macro and the active-row macro as the only incremental patterns.
3. Generate the CTE skeleton from a lineage graph, and stop wherever a port has two possible origins.
4. Register the model in `OBJECT_CONFIG`, then run the test procedure.
5. A person reviews the diff and the verification SQL before the presentation procedure.

### Informatica-to-dbt steps in the conversion prompt

Same method, smaller set. Weights sum to 48. These percentages are about generating SQL from a complete export. They are not a claim that the FDIC371 model was generated that way.

| Activity | Weight | Automation potential | Manual verification | Reason |
|---|---:|---:|---|---|
| Source and target lineage extraction | 6 | 85% | Ports the parser marks as dropped or duplicate | The arrow text is mechanical |
| Source qualifier CTEs | 4 | 80% | Commented filters must stay comments | Filters are text |
| Join condition generation | 5 | 50% | Join type when the export says only the key | The export must say inner or left |
| Lookup CTE and left join | 6 | 60% | Which return port when more than one is connected | The prompt forbids guessing |
| Expression conversion | 8 | 55% | `IIF` and dates translate; nested logic needs a read | Function table is fixed; meaning is not |
| Variable port order | 4 | 40% | A variable that refers to itself must stop the generator | Order can be derived; running totals cannot |
| UDF to dbt macro | 3 | 20% | The UDF body is often absent | No body, no macro |
| Target SELECT | 4 | 75% | Column order against the export | Order is in the file |
| YAML documentation | 2 | 70% | Descriptions only from the export | Empty descriptions stay empty |
| Lineage report | 2 | 90% | Someone checks the rows | The table can be emitted with the SQL |
| SQL compile check | 2 | 95% | Compile does not prove the rule | `dbt parse` or compile |
| Mapping completeness | 2 | 50% | A missing port is a stop, not a default | The generator can count ports |

Weighted automated effort = 30.10. Overall for this conversion slice = 30.10 / 48 = **63%**.

Compile success is not business-rule validation. Activity "SQL compile check" is 95% automatable and still does not move activity "expression conversion" above 55%.
