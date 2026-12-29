{# Shared lookup of STG1_ACCTUSERDEFINED_OPNDTA.
   Each Informatica lookup keeps its own userfieldcd filter and output columns.
   The latest ETL_LOAD_DATE predicate is the lookup source filter used by these mappings. #}
{% macro lkp_acctuserdefined(columns, userfieldcd, extra_filter=none) %}
    SELECT
        {% for c in columns %}{{ c }}{% if not loop.last %},{% endif %}
        {% endfor %}
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (SELECT MAX(etl_load_date) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
      AND userfieldcd = '{{ userfieldcd }}'
      {% if extra_filter %}
      AND {{ extra_filter }}
      {% endif %}
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
{% endmacro %}
