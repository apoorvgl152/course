{# Shared Informatica insert/update dimension pipeline.
   Used by every subtype dimension model so the router, key, and SCD rules stay in one place.

   NewLookupRow:
     1 = no current target row, insert
     2 = current target row differs on a compare column, update
     0 = current target row is unchanged, keep the stored row

   Sequence NEXTVAL is numbered only for insert rows, matching the mapping
   connector from the insert router group into the sequence. #}
{% macro ins_upd_dimension(
    mapping_name,
    target_name,
    stg2_model,
    source_select,
    lookup_columns,
    keys,
    compare_columns,
    columns,
    update_from_source,
    lookup_filter=none,
    key_mode='sum',
    unmatched_column='ACCOUNT_NUMBER'
) %}
-- Mapping: {{ mapping_name }}
-- Target: {{ target_name }}
-- STG2 source and source qualifier -> CTE sq
-- Lookup LKP_MAX_DIM_ACCOUNT -> CTE lkp_max_dim_account
-- Lookup target table -> CTE lkp_ins_upd_target
-- Dynamic lookup NewLookupRow -> CTE classified
-- Expression dimension key -> CTE exp_dimension_key
-- Router insert / update / unchanged -> CTE insert_rows, update_rows, unchanged_rows
-- SCD type 1 or type 2 -> CTE final

{{ config(
    materialized='incremental' if (var('scd_type', 1) | int) == 1 else 'table',
    incremental_strategy='merge',
    unique_key=keys,
    on_schema_change='append_new_columns'
) }}

WITH
-- Source qualifier. Filter-only work already happened in the STG2 model.
sq AS (
    SELECT
        {{ source_select | indent(8) }}
    FROM {{ ref(stg2_model) }}
),

-- Unconnected lookup :LKP.LKP_MAX_DIM_ACCOUNT(0). SQL override is MAX(DIM_ACCOUNT_ID).
lkp_max_dim_account AS (
    SELECT MAX(DIM_ACCOUNT_ID) AS DIM_ACCOUNT_ID
    FROM {{ ref('dim_account') }}
),

-- Connected dynamic lookup of the current target row.
lkp_ins_upd_target AS (
    {% if dim_prior_relation_exists() %}
    SELECT
        {% for c in lookup_columns %}{{ c }}{% if not loop.last %},{% endif %}
        {% endfor %}
    FROM {{ this }}
    {% if lookup_filter %}
    WHERE {{ lookup_filter }}
    {% endif %}
    {% if (var('scd_type', 1) | int) == 2 %}
    -- Type 2 compares against the current version only.
    {% if lookup_filter %}AND{% else %}WHERE{% endif %} {{ session_as_of_date(active=true) }}
    {% endif %}
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY {{ keys | join(', ') }} ORDER BY {{ keys | join(', ') }}) = 1
    {% else %}
    SELECT
        {% for c in lookup_columns %}CAST(NULL AS VARCHAR) AS {{ c }}{% if not loop.last %},{% endif %}
        {% endfor %}
    WHERE 1 = 0
    {% endif %}
),

-- NewLookupRow 1 insert, 2 update, 0 unchanged.
classified AS (
    SELECT
        sq.*,
        lkp_ins_upd_target.DIM_ACCOUNT_ID AS EXISTING_DIM_ACCOUNT_ID,
        CASE
            WHEN lkp_ins_upd_target.{{ unmatched_column }} IS NULL THEN 1
            WHEN {% for c in compare_columns %}sq.{{ c }} IS DISTINCT FROM lkp_ins_upd_target.{{ c }}{% if not loop.last %} OR {% endif %}{% endfor %} THEN 2
            ELSE 0
        END AS NEWLOOKUPROW
    FROM sq
    LEFT JOIN lkp_ins_upd_target
        ON {% for k in keys %}lkp_ins_upd_target.{{ k }} = sq.{{ k }}{% if not loop.last %} AND {% endif %}{% endfor %}
),

-- V_MAX_DIM_ACCOUNT_ID and NEXTVAL. NEXTVAL advances only for NewLookupRow = 1.
exp_dimension_key AS (
    SELECT
        classified.*,
        lkp_max_dim_account.DIM_ACCOUNT_ID AS V_MAX_DIM_ACCOUNT_ID,
        ROW_NUMBER() OVER (
            PARTITION BY CASE WHEN classified.NEWLOOKUPROW = 1 THEN 1 ELSE 0 END
            ORDER BY {% for k in keys %}classified.{{ k }}{% if not loop.last %}, {% endif %}{% endfor %}
        ) AS NEXTVAL,
        {% if key_mode == 'master_line' %}
        -- Mapping expression: IIF(V_MAX_DIM_ACCOUNT_ID, V_MAX_DIM_ACCOUNT_ID, 0) + NEXTVAL
        CASE
            WHEN lkp_max_dim_account.DIM_ACCOUNT_ID IS NULL THEN 0
            ELSE lkp_max_dim_account.DIM_ACCOUNT_ID
        END + NEXTVAL AS O_DIM_ACCOUNT_ID
        {% else %}
        -- Mapping expression: V_MAX_DIM_ACCOUNT_ID + NEXTVAL
        lkp_max_dim_account.DIM_ACCOUNT_ID + NEXTVAL AS O_DIM_ACCOUNT_ID
        {% endif %}
    FROM classified
    LEFT JOIN lkp_max_dim_account ON 1 = 1
),

-- Insert router group. New rows take the generated dimension key.
insert_rows AS (
    SELECT
        {% for c in columns %}
        {% if c == 'DIM_ACCOUNT_ID' %}exp_dimension_key.O_DIM_ACCOUNT_ID{% else %}exp_dimension_key.{{ c }}{% endif %} AS {{ c }}{% if not loop.last %},{% endif %}
        {% endfor %}
    FROM exp_dimension_key
    WHERE exp_dimension_key.NEWLOOKUPROW = 1
),

-- Update router group. Columns not mapped on the update target stay on the stored row.
update_rows AS (
    SELECT
        {% for c in columns %}
        {% if c in update_from_source %}exp_dimension_key.{{ c }}{% else %}lkp_ins_upd_target.{{ c }}{% endif %} AS {{ c }}{% if not loop.last %},{% endif %}
        {% endfor %}
    FROM exp_dimension_key
    INNER JOIN lkp_ins_upd_target
        ON {% for k in keys %}lkp_ins_upd_target.{{ k }} = exp_dimension_key.{{ k }}{% if not loop.last %} AND {% endif %}{% endfor %}
    WHERE exp_dimension_key.NEWLOOKUPROW = 2
),

-- Default router group and target rows absent from this batch stay unchanged.
unchanged_rows AS (
    SELECT
        {% for c in columns %}lkp_ins_upd_target.{{ c }}{% if not loop.last %},{% endif %}
        {% endfor %}
    FROM lkp_ins_upd_target
    WHERE NOT EXISTS (
        SELECT 1
        FROM classified
        WHERE {% for k in keys %}classified.{{ k }} = lkp_ins_upd_target.{{ k }}{% if not loop.last %} AND {% endif %}{% endfor %}
          AND classified.NEWLOOKUPROW IN (1, 2)
    )
),

incoming AS (
    SELECT * FROM insert_rows
    UNION ALL
    SELECT * FROM update_rows
),

{% if (var('scd_type', 1) | int) == 2 %}
-- Full target history, including expired versions, for the type 2 rebuild.
existing_all AS (
    {% if dim_prior_relation_exists() %}
    SELECT *
    FROM {{ this }}
    {% else %}
    SELECT
        {% for c in columns %}CAST(NULL AS VARCHAR) AS {{ c }},
        {% endfor %}
        CAST(NULL AS DATE) AS EFF_START_DATE,
        CAST(NULL AS DATE) AS EFF_END_DATE,
        CAST(NULL AS VARCHAR) AS CURRENT_FLAG
    WHERE 1 = 0
    {% endif %}
),
{% endif %}

final AS (
    {{ scd_apply(
        incoming_relation='incoming',
        unchanged_relation='unchanged_rows',
        existing_relation=("existing_all" if (var('scd_type', 1) | int) == 2 else "lkp_ins_upd_target"),
        natural_keys=keys,
        columns=columns,
        surrogate_key='DIM_ACCOUNT_ID'
    ) }}
)

SELECT * FROM final
{% endmacro %}
