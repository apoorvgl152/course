"""Checks the CRA gold dbt project against the Informatica mappings."""

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "edh_cra_gold"


def read(relative: str) -> str:
    return (ROOT / relative).read_text()


def test_one_model_per_gold_target():
    gold = sorted(path.name for path in (ROOT / "models" / "gold").glob("*.sql"))
    assert gold == [
        "dim_daily_cra_attachments.sql",
        "dim_daily_cra_lending_loan.sql",
        "dim_period_cra_attachments.sql",
        "dim_period_cra_lending_loan.sql",
    ]


def test_daily_loan_reads_silver_through_ref_and_keeps_the_router():
    sql = read("models/gold/dim_daily_cra_lending_loan.sql")
    assert "ref('silver_loan_cra')" in sql
    assert "ref('silver_basis_cra')" in sql
    assert "STAGEDW" not in sql
    assert "STG1_LOAN_CRA" not in sql
    assert "read_silver" in sql
    assert "TYPE2" in sql
    assert "var('missing_account_id')" in sql
    assert "var(\"pfsc_source_system_name\")" in sql
    assert "dim_as_of_date_v_id" in sql
    assert "dep_fin_service_cd_amount" in sql


def test_attachments_join_loan_on_cra_id():
    sql = read("models/gold/dim_daily_cra_attachments.sql")
    assert "on loan.cra_id = attachments.loanid" in sql
    assert "ref('silver_attachments_cra')" in sql
    assert "ref('silver_loan_cra')" in sql


def test_period_models_read_daily_gold_not_silver():
    loan = read("models/gold/dim_period_cra_lending_loan.sql")
    attachments = read("models/gold/dim_period_cra_attachments.sql")
    assert "ref('dim_daily_cra_lending_loan')" in loan
    assert "ref('silver_" not in loan
    assert "ref('dim_daily_cra_attachments')" in attachments
    assert "as_of_calendar_date <=" in loan


def test_string_constants_live_in_variables():
    project = read("dbt_project.yml")
    macro = read("macros/account_lookup.sql")
    assert 'pfsc_source_system_name: "PFSC"' in project
    assert "var(\"pfsc_source_system_name\")" in macro
    assert "'PFSC'" not in read("models/gold/dim_daily_cra_lending_loan.sql")


def test_scd_type3_is_rejected_and_type1_and_snapshot_exist():
    macro = read("macros/read_silver.sql")
    assert "TYPE3" in macro
    assert "not implemented" in macro
    assert "TYPE1" in macro
    assert "SNAPSHOT" in macro
    assert "is_current_flag = true" in macro
    assert "max(etl_load_date)" in macro


def test_metadata_log_is_optional_and_uses_the_config_seed():
    macro = read("macros/edh_metadata_log.sql")
    assert "edh_write_metadata_logs" in macro
    assert "JOB_LOG" in macro
    assert "OBJECT_LOG" in macro
    assert "OBJECT_VALIDATION_LOG" in macro
    assert "object_config_cra_gold" in macro
    assert "unload_gold_model_to_stage" in macro


def test_no_live_secrets_in_the_project():
    text = "\n".join(path.read_text(errors="ignore") for path in ROOT.rglob("*") if path.is_file())
    for blocked in ("snowflakecomputing", "gmail.com", "334296257544", "BEGIN PRIVATE KEY"):
        assert blocked not in text
