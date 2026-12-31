-- DIM table: DIM_CUSTOMER_PERSON_TYPE_XREF
-- Workflow: wf_DIM_CUSTOMER_PERSON_TYPE_XREF
-- Mapping: m_INS_UPD_DIM_CUSTOMER_PERSON_TYPE_XREF
-- Target: DIM_CUSTOMER_PERSON_TYPE_XREF
-- Keys: DIM_CUSTOMER_ID, DIM_PERSON_TYPE_V_ID
--
-- Insert writes every target column.
-- Update writes EFFECTIVE_DATE, INACTIVE_DATE, and LAST_UPDATE_DATE.
-- CREATE_DATE and SOURCE_SYSTEM_NAME stay on the stored row during an update.
-- Compare columns for NewLookupRow = 2: EFFECTIVE_DATE, INACTIVE_DATE.

{{ config(
    materialized='incremental' if (var('scd_type', 1) | int) == 1 else 'table',
    incremental_strategy='merge',
    unique_key=['DIM_CUSTOMER_ID', 'DIM_PERSON_TYPE_V_ID'],
    on_schema_change='append_new_columns'
) }}

WITH
sq AS (
    SELECT
        DIM_CUSTOMER_ID,
        DIM_PERSON_TYPE_V_ID,
        EFFECTIVE_DATE,
        INACTIVE_DATE,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME
    FROM {{ ref('stg2_dim_cust_pers_type_xref') }}
),

-- Dynamic lookup of the current target row. Mapping policy on multiple match: Report Error.
lkp_target AS (
    {% if dim_prior_relation_exists() %}
    SELECT
        DIM_CUSTOMER_ID,
        DIM_PERSON_TYPE_V_ID,
        EFFECTIVE_DATE,
        INACTIVE_DATE,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME
    FROM {{ this }}
    {% if (var('scd_type', 1) | int) == 2 %}
    WHERE {{ session_as_of_date(active=true) }}
    {% endif %}
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY DIM_CUSTOMER_ID, DIM_PERSON_TYPE_V_ID
        ORDER BY DIM_CUSTOMER_ID, DIM_PERSON_TYPE_V_ID
    ) = 1
    {% else %}
    SELECT
        CAST(NULL AS NUMBER) AS DIM_CUSTOMER_ID,
        CAST(NULL AS NUMBER) AS DIM_PERSON_TYPE_V_ID,
        CAST(NULL AS TIMESTAMP) AS EFFECTIVE_DATE,
        CAST(NULL AS TIMESTAMP) AS INACTIVE_DATE,
        CAST(NULL AS TIMESTAMP) AS CREATE_DATE,
        CAST(NULL AS TIMESTAMP) AS LAST_UPDATE_DATE,
        CAST(NULL AS VARCHAR) AS SOURCE_SYSTEM_NAME
    WHERE 1 = 0
    {% endif %}
),

-- NewLookupRow 1 = insert, 2 = update, 0 = unchanged.
classified AS (
    SELECT
        sq.*,
        CASE
            WHEN lkp_target.DIM_CUSTOMER_ID IS NULL THEN 1
            WHEN sq.EFFECTIVE_DATE IS DISTINCT FROM lkp_target.EFFECTIVE_DATE
              OR sq.INACTIVE_DATE IS DISTINCT FROM lkp_target.INACTIVE_DATE THEN 2
            ELSE 0
        END AS NEWLOOKUPROW
    FROM sq
    LEFT JOIN lkp_target
        ON lkp_target.DIM_CUSTOMER_ID = sq.DIM_CUSTOMER_ID
       AND lkp_target.DIM_PERSON_TYPE_V_ID = sq.DIM_PERSON_TYPE_V_ID
),

insert_rows AS (
    SELECT
        DIM_CUSTOMER_ID,
        DIM_PERSON_TYPE_V_ID,
        EFFECTIVE_DATE,
        INACTIVE_DATE,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME
    FROM classified
    WHERE NEWLOOKUPROW = 1
),

update_rows AS (
    SELECT
        classified.DIM_CUSTOMER_ID,
        classified.DIM_PERSON_TYPE_V_ID,
        classified.EFFECTIVE_DATE,
        classified.INACTIVE_DATE,
        lkp_target.CREATE_DATE,
        classified.LAST_UPDATE_DATE,
        lkp_target.SOURCE_SYSTEM_NAME
    FROM classified
    INNER JOIN lkp_target
        ON lkp_target.DIM_CUSTOMER_ID = classified.DIM_CUSTOMER_ID
       AND lkp_target.DIM_PERSON_TYPE_V_ID = classified.DIM_PERSON_TYPE_V_ID
    WHERE classified.NEWLOOKUPROW = 2
),

unchanged_rows AS (
    SELECT
        lkp_target.DIM_CUSTOMER_ID,
        lkp_target.DIM_PERSON_TYPE_V_ID,
        lkp_target.EFFECTIVE_DATE,
        lkp_target.INACTIVE_DATE,
        lkp_target.CREATE_DATE,
        lkp_target.LAST_UPDATE_DATE,
        lkp_target.SOURCE_SYSTEM_NAME
    FROM lkp_target
    WHERE NOT EXISTS (
        SELECT 1
        FROM classified
        WHERE classified.DIM_CUSTOMER_ID = lkp_target.DIM_CUSTOMER_ID
          AND classified.DIM_PERSON_TYPE_V_ID = lkp_target.DIM_PERSON_TYPE_V_ID
          AND classified.NEWLOOKUPROW IN (1, 2)
    )
),

incoming AS (
    SELECT * FROM insert_rows
    UNION ALL
    SELECT * FROM update_rows
),

{% if (var('scd_type', 1) | int) == 2 %}
existing_all AS (
    {% if dim_prior_relation_exists() %}
    SELECT * FROM {{ this }}
    {% else %}
    SELECT
        CAST(NULL AS NUMBER) AS DIM_CUSTOMER_ID,
        CAST(NULL AS NUMBER) AS DIM_PERSON_TYPE_V_ID,
        CAST(NULL AS TIMESTAMP) AS EFFECTIVE_DATE,
        CAST(NULL AS TIMESTAMP) AS INACTIVE_DATE,
        CAST(NULL AS TIMESTAMP) AS CREATE_DATE,
        CAST(NULL AS TIMESTAMP) AS LAST_UPDATE_DATE,
        CAST(NULL AS VARCHAR) AS SOURCE_SYSTEM_NAME,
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
        existing_relation=("existing_all" if (var('scd_type', 1) | int) == 2 else "lkp_target"),
        natural_keys=['DIM_CUSTOMER_ID', 'DIM_PERSON_TYPE_V_ID'],
        columns=['DIM_CUSTOMER_ID', 'DIM_PERSON_TYPE_V_ID', 'EFFECTIVE_DATE', 'INACTIVE_DATE', 'CREATE_DATE', 'LAST_UPDATE_DATE', 'SOURCE_SYSTEM_NAME'],
        surrogate_key='DIM_CUSTOMER_ID'
    ) }}
)

SELECT * FROM final
