{# Type 1 overwrites the current row and keeps the surrogate key.
   Type 2 expires the current row and inserts a new version with the same surrogate key.
   scd_type defaults to 1 to match the Informatica insert/update mappings.
   Type 2 history columns are EFF_START_DATE, EFF_END_DATE, and CURRENT_FLAG. #}
{% macro scd_apply(incoming_relation, unchanged_relation, existing_relation, natural_keys, columns, surrogate_key) %}
    {%- set scd_type = var('scd_type', 1) | int -%}
    {%- if scd_type == 2 -%}
        {{ scd_type_2(incoming_relation, unchanged_relation, existing_relation, natural_keys, columns, surrogate_key) }}
    {%- else -%}
        {{ scd_type_1(incoming_relation, unchanged_relation, columns) }}
    {%- endif -%}
{% endmacro %}

{% macro scd_type_1(incoming_relation, unchanged_relation, columns) %}
    SELECT
        {% for c in columns %}{{ c }}{% if not loop.last %},{% endif %}
        {% endfor %}
    FROM {{ unchanged_relation }}
    UNION ALL
    SELECT
        {% for c in columns %}{{ c }}{% if not loop.last %},{% endif %}
        {% endfor %}
    FROM {{ incoming_relation }}
{% endmacro %}

{% macro dim_prior_relation_exists() %}
    {%- if (var('scd_type', 1) | int) == 2 -%}
        {%- if execute -%}
            {{ return(load_relation(this) is not none) }}
        {%- else -%}
            {{ return(false) }}
        {%- endif -%}
    {%- else -%}
        {{ return(is_incremental()) }}
    {%- endif -%}
{% endmacro %}

{% macro scd_type_2(incoming_relation, unchanged_relation, existing_relation, natural_keys, columns, surrogate_key) %}
    {# Prior versions that are no longer current stay as stored. #}
    SELECT
        {% for c in columns %}existing.{{ c }},
        {% endfor %}
        existing.EFF_START_DATE,
        existing.EFF_END_DATE,
        existing.CURRENT_FLAG
    FROM {{ existing_relation }} existing
    WHERE NOT ({{ session_as_of_date(active=true, alias='existing') }})

    UNION ALL

    {# Current rows with no insert or update in this run keep their effective window. #}
    SELECT
        {% for c in columns %}unchanged.{{ c }},
        {% endfor %}
        current_row.EFF_START_DATE,
        current_row.EFF_END_DATE,
        current_row.CURRENT_FLAG
    FROM {{ unchanged_relation }} unchanged
    INNER JOIN {{ existing_relation }} current_row
        ON {% for k in natural_keys %}current_row.{{ k }} = unchanged.{{ k }}{% if not loop.last %} AND {% endif %}{% endfor %}
       AND {{ session_as_of_date(active=true, alias='current_row') }}

    UNION ALL

    {# A changed current row is expired on the session as-of date. #}
    SELECT
        {% for c in columns %}existing.{{ c }},
        {% endfor %}
        existing.EFF_START_DATE,
        TO_DATE({{ session_as_of_date() }}, 'MM/DD/YYYY') AS EFF_END_DATE,
        'N' AS CURRENT_FLAG
    FROM {{ existing_relation }} existing
    INNER JOIN {{ incoming_relation }} incoming
        ON {% for k in natural_keys %}existing.{{ k }} = incoming.{{ k }}{% if not loop.last %} AND {% endif %}{% endfor %}
    WHERE {{ session_as_of_date(active=true, alias='existing') }}

    UNION ALL

    {# Inserts and changed rows become the new current version. #}
    SELECT
        {% for c in columns %}incoming.{{ c }},
        {% endfor %}
        TO_DATE({{ session_as_of_date() }}, 'MM/DD/YYYY') AS EFF_START_DATE,
        CAST(NULL AS DATE) AS EFF_END_DATE,
        'Y' AS CURRENT_FLAG
    FROM {{ incoming_relation }} incoming
{% endmacro %}
