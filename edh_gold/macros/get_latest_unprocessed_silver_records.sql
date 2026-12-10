{% macro get_latest_unprocessed_silver_records(
    source_relation,
    target_relation,
    business_key_column,
    target_etl_load_date_column,
    apply_target_filter=true
) %}
    {#-
      Latest Silver row per business key, optionally excluding loads already
      stored on the Gold target.

      Snowflake rejects a correlated MAX() in WHERE:
        WHERE src.ETL_LOAD_DATE = (SELECT MAX(src2.ETL_LOAD_DATE) ...)
      The MAX is computed in silver_max_load / target_max_load, then joined.
      An empty Gold table returns no watermark rows. The left join keeps every
      latest Silver row because the watermark is null.
    -#}
    {%- set identifier_pattern = '^[A-Za-z_][A-Za-z0-9_]*$' -%}
    {%- if not modules.re.match(identifier_pattern, business_key_column) -%}
        {{ exceptions.raise_compiler_error(
            'business_key_column must be one identifier. Got: ' ~ business_key_column
        ) }}
    {%- endif -%}
    {%- if not modules.re.match(identifier_pattern, target_etl_load_date_column) -%}
        {{ exceptions.raise_compiler_error(
            'target_etl_load_date_column must be one identifier. Got: ' ~ target_etl_load_date_column
        ) }}
    {%- endif -%}

    with silver_max_load as (
        select
            {{ business_key_column }} as business_key,
            max(ETL_LOAD_DATE) as max_etl_load_date
        from {{ source_relation }}
        group by {{ business_key_column }}
    ),
    silver_latest as (
        select src.*
        from {{ source_relation }} as src
        inner join silver_max_load
            on silver_max_load.business_key = src.{{ business_key_column }}
           and silver_max_load.max_etl_load_date = src.ETL_LOAD_DATE
    )
    {%- if apply_target_filter and is_incremental() -%}
    ,
    target_max_load as (
        select
            {{ business_key_column }} as business_key,
            max({{ target_etl_load_date_column }}) as max_target_etl_load_date
        from {{ target_relation }}
        group by {{ business_key_column }}
    )
    select silver_latest.*
    from silver_latest
    left join target_max_load
        on target_max_load.business_key = silver_latest.{{ business_key_column }}
    where target_max_load.max_target_etl_load_date is null
       or silver_latest.ETL_LOAD_DATE > target_max_load.max_target_etl_load_date
    {%- else -%}
    select *
    from silver_latest
    {%- endif -%}
{% endmacro %}
