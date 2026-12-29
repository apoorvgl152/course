{# As-of date and active-record predicate live in this macro.
   No-arg call returns the quoted session date used by TO_DATE(..., 'MM/DD/YYYY').
   Pass active=true to also restrict Type 2 rows to the current version. #}
{% macro session_as_of_date(active=false, current_flag_column='CURRENT_FLAG', alias=none) %}
    {%- set prefix = (alias ~ '.') if alias else '' -%}
    {%- if active -%}
        {{ prefix }}{{ current_flag_column }} = 'Y'
        AND {{ prefix }}EFF_START_DATE <= TO_DATE({{ session_as_of_date() }}, 'MM/DD/YYYY')
        AND ({{ prefix }}EFF_END_DATE IS NULL OR {{ prefix }}EFF_END_DATE > TO_DATE({{ session_as_of_date() }}, 'MM/DD/YYYY'))
    {%- else -%}
        '{{ var("as_of_date") }}'
    {%- endif -%}
{% endmacro %}
