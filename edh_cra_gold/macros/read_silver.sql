{% macro read_silver(relation, scd_type='TYPE2', restrict_to_as_of=true) %}
    {#-
      How a gold model reads a silver table.
      TYPE2 is what these CRA models use: active SCD2 rows, then the latest load date.
      TYPE1 keeps the latest load and ignores the active flag. The silver table is
      assumed to carry etl_load_date. SNAPSHOT keeps every row of that as-of date
      at the latest load, including inactive history.
      TYPE3 is not implemented.
    -#}
    {%- if scd_type == 'TYPE3' -%}
        {{ exceptions.raise_compiler_error(
            'SCD Type 3 is not implemented. It is a later enhancement, not part of the CRA gold models.'
        ) }}
    {%- elif scd_type not in ['TYPE1', 'TYPE2', 'SNAPSHOT'] -%}
        {{ exceptions.raise_compiler_error('Unknown SCD type: ' ~ scd_type) }}
    {%- endif -%}
    (
        select *
        from {{ relation }}
        where 1 = 1
        {%- if scd_type == 'TYPE2' %}
            and is_current_flag = true
        {%- endif %}
        {%- if restrict_to_as_of and scd_type in ['TYPE2', 'SNAPSHOT'] %}
            and as_of_date = to_date('{{ var("as_of_date") }}', 'MM/DD/YYYY')
        {%- endif %}
        qualify etl_load_date = max(etl_load_date) over ()
    )
{% endmacro %}
