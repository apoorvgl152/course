{% macro get_active_silver_records(
    source_relation,
    active_status_value,
    as_of_sql,
    status_column='STATUS_FLAG',
    date_from_column='DATE_FROM',
    date_to_column='DATE_TO'
) %}
    {#-
      Proposed reader for Silver tables that carry DATE_FROM, DATE_TO, and
      STATUS_FLAG. This FDIC model does not call it. Those columns are not on
      the Silver tables yet, and the active status value was not specified.
      Passing the value in keeps the macro from inventing 'A', 'Y', or 1.
    -#}
    {%- if active_status_value is none or as_of_sql is none -%}
        {{ exceptions.raise_compiler_error(
            'get_active_silver_records needs active_status_value and as_of_sql. Neither is defined in the supplied files.'
        ) }}
    {%- endif -%}
    {%- for column_name in [status_column, date_from_column, date_to_column] -%}
        {%- if not modules.re.match('^[A-Za-z_][A-Za-z0-9_]*$', column_name) -%}
            {{ exceptions.raise_compiler_error('Column name is not one identifier: ' ~ column_name) }}
        {%- endif -%}
    {%- endfor -%}
    select *
    from {{ source_relation }}
    where {{ status_column }} = '{{ active_status_value }}'
      and {{ date_from_column }} <= {{ as_of_sql }}
      and (
          {{ date_to_column }} is null
          or {{ date_to_column }} > {{ as_of_sql }}
      )
{% endmacro %}
