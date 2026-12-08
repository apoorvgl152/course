# CRA gold dbt models

These models rebuild the four CRA dimension targets in `wf_DAILY_CRA_DW_DIMENSIONS` and `wf_MONTHLY_CRA_DW_DIMENSIONS`.

The explanation of the mapping checks, the metadata macros, and the choices that still need confirmation is in `docs/CRA-Gold-DBT-Models.docx` at the repository root.

Silver tables are not loaded yet. `dbt run` will not produce rows until `EDH_POC_DB.SILVER` has `loan_cra`, `basis_cra`, and `attachments_cra`, and the conformed `dim_account`, `dim_date`, and `dim_as_of_date` tables exist.

```bash
dbt parse
dbt seed
dbt run --select silver_loan_cra+ --vars '{as_of_date: 12/31/2025}'
```

Copy `profiles.yml.example` to your own profiles directory. Do not commit account details.

Metadata log writes stay off. Set `edh_write_metadata_logs` to `true` only after the `JOB_LOG`, `OBJECT_LOG`, and `OBJECT_VALIDATION_LOG` sequences exist in `EDH_POC_DB.METADATA_CONFIG`.
