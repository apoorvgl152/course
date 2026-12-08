{% macro edh_log_gold_run() %}
    {% if not execute %}
        {% do ref('object_config_cra_gold') %}
    {% endif %}
    {% if execute and var('edh_write_metadata_logs', false) %}
        {% set config_sql %}
            select job_id, business_keys, scd_type, legacy_target
            from {{ ref('object_config_cra_gold') }}
            where model_name = '{{ this.name }}'
        {% endset %}
        {% set config_rows = run_query(config_sql) %}
        {% if config_rows is none or config_rows.rows | length == 0 %}
            {{ exceptions.raise_compiler_error(
                'No OBJECT_CONFIG stand-in row for model ' ~ this.name ~ ' in object_config_cra_gold.'
            ) }}
        {% endif %}
        {% set job_id = config_rows.rows[0][0] %}
        {% set business_keys = config_rows.rows[0][1] %}
        {% set scd_type = config_rows.rows[0][2] %}
        {% set message = 'business_keys=' ~ business_keys ~ '; scd_type=' ~ scd_type %}
        {% set log_sql %}
            insert into EDH_POC_DB.METADATA_CONFIG.JOB_LOG (
                JOB_LOG_ID, JOB_ID, RUN_ID, SOURCE_NAME, LOG_ENTITY, STATUS,
                START_TIME, END_TIME, LOG_LEVEL, MESSAGE, LOG_MESSAGE_TIMESTAMP, LAYER
            )
            select
                EDH_POC_DB.METADATA_CONFIG.JOB_LOG_SEQ.nextval,
                '{{ job_id }}',
                '{{ invocation_id }}',
                'CRA',
                '{{ this.name }}',
                'SUCCESS',
                to_timestamp_ntz('{{ run_started_at.strftime("%Y-%m-%d %H:%M:%S") }}'),
                current_timestamp(),
                'INFO',
                '{{ message }}',
                current_timestamp(),
                'GOLD';

            insert into EDH_POC_DB.METADATA_CONFIG.OBJECT_LOG (
                OBJECT_LOG_ID, JOB_ID, RUN_ID, SOURCE_NAME, OBJECT_ID, STATUS,
                START_TIME, END_TIME, LOG_LEVEL, MESSAGE, LOG_MESSAGE_TIMESTAMP,
                SOURCE_RECORD_COUNT, INSERTED_RECORD_COUNT, LAYER, TARGET_S3_FILE_PATH
            )
            select
                EDH_POC_DB.METADATA_CONFIG.OBJECT_LOG_SEQ.nextval,
                '{{ job_id }}',
                '{{ invocation_id }}',
                'CRA',
                '{{ this.name }}',
                'SUCCESS',
                to_timestamp_ntz('{{ run_started_at.strftime("%Y-%m-%d %H:%M:%S") }}'),
                current_timestamp(),
                'INFO',
                '{{ message }}',
                current_timestamp(),
                (select count(*) from {{ this }}),
                (select count(*) from {{ this }}),
                'GOLD',
                null
        {% endset %}
        {% do run_query(log_sql) %}
    {% endif %}
    select 1 as edh_log_placeholder
{% endmacro %}


{% macro edh_run_gold_validations() %}
    {% if not execute %}
        {% do ref('object_validation_config_cra_gold') %}
    {% endif %}
    {% if execute and var('edh_write_metadata_logs', false) %}
        {% set rules_sql %}
            select validation_type, column_name, is_critical
            from {{ ref('object_validation_config_cra_gold') }}
            where model_name = '{{ this.name }}'
              and is_active = true
        {% endset %}
        {% set rules = run_query(rules_sql) %}
        {% for rule in rules.rows %}
            {% set validation_type = rule[0] %}
            {% set column_name = rule[1] %}
            {% set is_critical = rule[2] %}
            {% if validation_type == 'NOT_NULL' %}
                {% set check_sql %}
                    select count(*) from {{ this }} where {{ column_name }} is null
                {% endset %}
            {% elif validation_type == 'ACCOUNT_RESOLVED' %}
                {% set check_sql %}
                    select count(*)
                    from {{ this }}
                    where {{ column_name }} = {{ var('missing_account_id') }}
                {% endset %}
            {% else %}
                {{ exceptions.raise_compiler_error(
                    'Validation type ' ~ validation_type ~ ' has no gold handler.'
                ) }}
            {% endif %}
            {% set failed_count = run_query(check_sql).rows[0][0] %}
            {% set status = 'SUCCESS' if failed_count == 0 else 'FAILED' %}
            {% set detail = validation_type ~ ' on ' ~ column_name ~ ' failed_rows=' ~ failed_count %}
            {% set write_sql %}
                insert into EDH_POC_DB.METADATA_CONFIG.OBJECT_VALIDATION_LOG (
                    VALIDATION_LOG_ID, OBJECT_ID, SOURCE_NAME, EXPECTED_VALUE, ACTUAL_VALUE,
                    STATUS, MESSAGE, START_TIME, END_TIME
                )
                select
                    EDH_POC_DB.METADATA_CONFIG.OBJECT_VALIDATION_LOG_ID_SEQ.nextval,
                    '{{ this.name }}',
                    'CRA',
                    '0',
                    '{{ failed_count }}',
                    '{{ status }}',
                    '{{ detail }}',
                    current_timestamp(),
                    current_timestamp()
            {% endset %}
            {% do run_query(write_sql) %}
            {% if status == 'FAILED' and is_critical in [true, 'true', 'TRUE', 'True'] %}
                {{ exceptions.raise_compiler_error(
                    'Critical gold validation failed for ' ~ this.name ~ ': ' ~ detail
                ) }}
            {% endif %}
        {% endfor %}
    {% endif %}
    select 1 as edh_validation_placeholder
{% endmacro %}


{% macro unload_gold_model_to_stage(stage_name) %}
    {#-
      dbt builds a table. When a later source must land as a file, unload that
      table after the model. None of the CRA gold targets are files, so the
      gold models do not call this.
    -#}
    copy into {{ stage_name }}/{{ this.name }}/
    from {{ this }}
    file_format = (type = parquet)
    overwrite = true
{% endmacro %}
