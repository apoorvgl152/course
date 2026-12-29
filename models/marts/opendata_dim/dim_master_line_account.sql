-- Mapping: m_INS_UPD_DIM_MASTER_LINE_ACCOUNT
-- Source STG2 -> CTE stg2 / SQ
-- Lookup LKP_INS_UPD_TARGET -> CTE lkp_ins_upd_target
-- Lookup LKP_MAX_DIM_ACCOUNT -> CTE lkp_max_dim_account
-- Expression dimension key -> CTE exp_dimension_key
-- Router NewLookupRow 1/2/0 -> CTE classified, insert_rows, update_rows
-- SCD Type 1 / Type 2 -> CTE final via scd_type_1 / scd_type_2
-- Target: DIM_MASTER_LINE_ACCOUNT

{{ config(
        materialized='incremental' if (var('scd_type', 1) | int) == 1 else 'table',
        incremental_strategy='merge',
        unique_key=['ACCOUNT_NUMBER', 'ACCOUNT_TYPE_CODE', 'BANK_ABBR_NAME', 'SOURCE_SYSTEM_NAME'],
        on_schema_change='append_new_columns'
    ) }}

WITH
stg2 AS (
    SELECT
        ACCOUNT_NUMBER,
        ACCOUNT_TYPE_DESC,
        ACCOUNT_TYPE_CODE,
        BANK_ABBR_NAME,
        AGENT_OFFICER_ID,
        PENDING_RATE_CHANGE_DATE,
        PENDING_RATE,
        PENDING_PAYMENT,
        SCHEDULE_FREQUENCY_DESC,
        SCHEDULE_TYPE,
        SCHEDULE_TYPE_DESCRIPTION,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME
    FROM {{ ref('stg2_dim_master_line_account') }}
),

sq AS (
    SELECT
        ACCOUNT_NUMBER,
        ACCOUNT_TYPE_DESC,
        ACCOUNT_TYPE_CODE,
        BANK_ABBR_NAME,
        AGENT_OFFICER_ID,
        PENDING_RATE_CHANGE_DATE,
        PENDING_RATE,
        PENDING_PAYMENT,
        SCHEDULE_FREQUENCY_DESC,
        SCHEDULE_TYPE,
        SCHEDULE_TYPE_DESCRIPTION,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME
    FROM stg2
),

lkp_max_dim_account AS (
    SELECT MAX(DIM_ACCOUNT_ID) AS DIM_ACCOUNT_ID
    FROM {{ ref('dim_account') }}
),

lkp_ins_upd_target AS (
    {% if dim_prior_relation_exists() %}
    SELECT
        DIM_ACCOUNT_ID,
        ACCOUNT_NUMBER,
        ACCOUNT_TYPE_CODE,
        BANK_ABBR_NAME,
        SOURCE_SYSTEM_NAME,
        ACCOUNT_TYPE_DESC,
        AGENT_OFFICER_ID,
        PENDING_RATE_CHANGE_DATE,
        PENDING_RATE,
        PENDING_PAYMENT,
        SCHEDULE_FREQUENCY_DESC,
        SCHEDULE_TYPE,
        SCHEDULE_TYPE_DESCRIPTION,
        CREATE_DATE
    FROM {{ this }}
    WHERE SOURCE_SYSTEM_NAME='FISERVOD'
    {% if (var('scd_type', 1) | int) == 2 %}
    AND {{ session_as_of_date(active=true) }}
    {% endif %}
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE, BANK_ABBR_NAME, SOURCE_SYSTEM_NAME ORDER BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE, BANK_ABBR_NAME, SOURCE_SYSTEM_NAME) = 1
    {% else %}
    SELECT
        CAST(NULL AS VARCHAR) AS DIM_ACCOUNT_ID, CAST(NULL AS VARCHAR) AS ACCOUNT_NUMBER, CAST(NULL AS VARCHAR) AS ACCOUNT_TYPE_CODE, CAST(NULL AS VARCHAR) AS BANK_ABBR_NAME, CAST(NULL AS VARCHAR) AS SOURCE_SYSTEM_NAME, CAST(NULL AS VARCHAR) AS ACCOUNT_TYPE_DESC, CAST(NULL AS VARCHAR) AS AGENT_OFFICER_ID, CAST(NULL AS VARCHAR) AS PENDING_RATE_CHANGE_DATE, CAST(NULL AS VARCHAR) AS PENDING_RATE, CAST(NULL AS VARCHAR) AS PENDING_PAYMENT, CAST(NULL AS VARCHAR) AS SCHEDULE_FREQUENCY_DESC, CAST(NULL AS VARCHAR) AS SCHEDULE_TYPE, CAST(NULL AS VARCHAR) AS SCHEDULE_TYPE_DESCRIPTION, CAST(NULL AS VARCHAR) AS CREATE_DATE
    WHERE 1 = 0
    {% endif %}
),

classified AS (
    SELECT
        sq.*,
        lkp_ins_upd_target.DIM_ACCOUNT_ID AS EXISTING_DIM_ACCOUNT_ID,
        CASE
            WHEN lkp_ins_upd_target.ACCOUNT_NUMBER IS NULL THEN 1
            WHEN sq.ACCOUNT_TYPE_DESC IS DISTINCT FROM lkp_ins_upd_target.ACCOUNT_TYPE_DESC OR sq.AGENT_OFFICER_ID IS DISTINCT FROM lkp_ins_upd_target.AGENT_OFFICER_ID OR sq.PENDING_RATE_CHANGE_DATE IS DISTINCT FROM lkp_ins_upd_target.PENDING_RATE_CHANGE_DATE OR sq.PENDING_RATE IS DISTINCT FROM lkp_ins_upd_target.PENDING_RATE OR sq.PENDING_PAYMENT IS DISTINCT FROM lkp_ins_upd_target.PENDING_PAYMENT OR sq.SCHEDULE_FREQUENCY_DESC IS DISTINCT FROM lkp_ins_upd_target.SCHEDULE_FREQUENCY_DESC OR sq.SCHEDULE_TYPE IS DISTINCT FROM lkp_ins_upd_target.SCHEDULE_TYPE OR sq.SCHEDULE_TYPE_DESCRIPTION IS DISTINCT FROM lkp_ins_upd_target.SCHEDULE_TYPE_DESCRIPTION THEN 2
            ELSE 0
        END AS NEWLOOKUPROW
    FROM sq
    LEFT JOIN lkp_ins_upd_target
        ON lkp_ins_upd_target.ACCOUNT_NUMBER = sq.ACCOUNT_NUMBER AND lkp_ins_upd_target.ACCOUNT_TYPE_CODE = sq.ACCOUNT_TYPE_CODE AND lkp_ins_upd_target.BANK_ABBR_NAME = sq.BANK_ABBR_NAME AND lkp_ins_upd_target.SOURCE_SYSTEM_NAME = sq.SOURCE_SYSTEM_NAME
),

exp_dimension_key_vars AS (
    SELECT
        classified.*,
        lkp_max_dim_account.DIM_ACCOUNT_ID AS V_MAX_DIM_ACCOUNT_ID,
        ROW_NUMBER() OVER (PARTITION BY CASE WHEN classified.NEWLOOKUPROW = 1 THEN 1 ELSE 0 END ORDER BY classified.ACCOUNT_NUMBER, classified.ACCOUNT_TYPE_CODE, classified.BANK_ABBR_NAME, classified.SOURCE_SYSTEM_NAME) AS NEXTVAL
    FROM classified
    LEFT JOIN lkp_max_dim_account ON 1 = 1
),

exp_dimension_key AS (
    SELECT
        exp_dimension_key_vars.*,
        CASE
            WHEN exp_dimension_key_vars.V_MAX_DIM_ACCOUNT_ID IS NULL THEN 0
            ELSE exp_dimension_key_vars.V_MAX_DIM_ACCOUNT_ID
        END + exp_dimension_key_vars.NEXTVAL AS O_DIM_ACCOUNT_ID
    FROM exp_dimension_key_vars
),

insert_rows AS (
    SELECT
        exp_dimension_key.O_DIM_ACCOUNT_ID AS DIM_ACCOUNT_ID,
        sq.ACCOUNT_NUMBER AS ACCOUNT_NUMBER,
        sq.ACCOUNT_TYPE_DESC AS ACCOUNT_TYPE_DESC,
        sq.ACCOUNT_TYPE_CODE AS ACCOUNT_TYPE_CODE,
        sq.BANK_ABBR_NAME AS BANK_ABBR_NAME,
        sq.AGENT_OFFICER_ID AS AGENT_OFFICER_ID,
        sq.PENDING_RATE_CHANGE_DATE AS PENDING_RATE_CHANGE_DATE,
        sq.PENDING_RATE AS PENDING_RATE,
        sq.PENDING_PAYMENT AS PENDING_PAYMENT,
        sq.SCHEDULE_FREQUENCY_DESC AS SCHEDULE_FREQUENCY_DESC,
        sq.SCHEDULE_TYPE AS SCHEDULE_TYPE,
        sq.SCHEDULE_TYPE_DESCRIPTION AS SCHEDULE_TYPE_DESCRIPTION,
        sq.CREATE_DATE AS CREATE_DATE,
        sq.LAST_UPDATE_DATE AS LAST_UPDATE_DATE,
        sq.SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME
    FROM exp_dimension_key sq
    LEFT JOIN lkp_ins_upd_target
        ON lkp_ins_upd_target.ACCOUNT_NUMBER = sq.ACCOUNT_NUMBER AND lkp_ins_upd_target.ACCOUNT_TYPE_CODE = sq.ACCOUNT_TYPE_CODE AND lkp_ins_upd_target.BANK_ABBR_NAME = sq.BANK_ABBR_NAME AND lkp_ins_upd_target.SOURCE_SYSTEM_NAME = sq.SOURCE_SYSTEM_NAME
    WHERE sq.NEWLOOKUPROW = 1
),

update_rows AS (
    SELECT
        lkp_ins_upd_target.DIM_ACCOUNT_ID AS DIM_ACCOUNT_ID,
        sq.ACCOUNT_NUMBER AS ACCOUNT_NUMBER,
        sq.ACCOUNT_TYPE_DESC AS ACCOUNT_TYPE_DESC,
        sq.ACCOUNT_TYPE_CODE AS ACCOUNT_TYPE_CODE,
        sq.BANK_ABBR_NAME AS BANK_ABBR_NAME,
        sq.AGENT_OFFICER_ID AS AGENT_OFFICER_ID,
        sq.PENDING_RATE_CHANGE_DATE AS PENDING_RATE_CHANGE_DATE,
        sq.PENDING_RATE AS PENDING_RATE,
        sq.PENDING_PAYMENT AS PENDING_PAYMENT,
        sq.SCHEDULE_FREQUENCY_DESC AS SCHEDULE_FREQUENCY_DESC,
        sq.SCHEDULE_TYPE AS SCHEDULE_TYPE,
        sq.SCHEDULE_TYPE_DESCRIPTION AS SCHEDULE_TYPE_DESCRIPTION,
        lkp_ins_upd_target.CREATE_DATE AS CREATE_DATE,
        sq.LAST_UPDATE_DATE AS LAST_UPDATE_DATE,
        sq.SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME
    FROM exp_dimension_key sq
    INNER JOIN lkp_ins_upd_target
        ON lkp_ins_upd_target.ACCOUNT_NUMBER = sq.ACCOUNT_NUMBER AND lkp_ins_upd_target.ACCOUNT_TYPE_CODE = sq.ACCOUNT_TYPE_CODE AND lkp_ins_upd_target.BANK_ABBR_NAME = sq.BANK_ABBR_NAME AND lkp_ins_upd_target.SOURCE_SYSTEM_NAME = sq.SOURCE_SYSTEM_NAME
    WHERE sq.NEWLOOKUPROW = 2
),

unchanged_rows AS (
    SELECT
        lkp_ins_upd_target.DIM_ACCOUNT_ID AS DIM_ACCOUNT_ID,
        lkp_ins_upd_target.ACCOUNT_NUMBER AS ACCOUNT_NUMBER,
        lkp_ins_upd_target.ACCOUNT_TYPE_DESC AS ACCOUNT_TYPE_DESC,
        lkp_ins_upd_target.ACCOUNT_TYPE_CODE AS ACCOUNT_TYPE_CODE,
        lkp_ins_upd_target.BANK_ABBR_NAME AS BANK_ABBR_NAME,
        lkp_ins_upd_target.AGENT_OFFICER_ID AS AGENT_OFFICER_ID,
        lkp_ins_upd_target.PENDING_RATE_CHANGE_DATE AS PENDING_RATE_CHANGE_DATE,
        lkp_ins_upd_target.PENDING_RATE AS PENDING_RATE,
        lkp_ins_upd_target.PENDING_PAYMENT AS PENDING_PAYMENT,
        lkp_ins_upd_target.SCHEDULE_FREQUENCY_DESC AS SCHEDULE_FREQUENCY_DESC,
        lkp_ins_upd_target.SCHEDULE_TYPE AS SCHEDULE_TYPE,
        lkp_ins_upd_target.SCHEDULE_TYPE_DESCRIPTION AS SCHEDULE_TYPE_DESCRIPTION,
        lkp_ins_upd_target.CREATE_DATE AS CREATE_DATE,
        lkp_ins_upd_target.LAST_UPDATE_DATE AS LAST_UPDATE_DATE,
        lkp_ins_upd_target.SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME
    FROM lkp_ins_upd_target
    WHERE NOT EXISTS (
        SELECT 1
        FROM classified
        WHERE classified.ACCOUNT_NUMBER = lkp_ins_upd_target.ACCOUNT_NUMBER AND classified.ACCOUNT_TYPE_CODE = lkp_ins_upd_target.ACCOUNT_TYPE_CODE AND classified.BANK_ABBR_NAME = lkp_ins_upd_target.BANK_ABBR_NAME AND classified.SOURCE_SYSTEM_NAME = lkp_ins_upd_target.SOURCE_SYSTEM_NAME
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
    SELECT *
    FROM {{ this }}
    {% else %}
    SELECT
        CAST(NULL AS VARCHAR) AS DIM_ACCOUNT_ID,
        CAST(NULL AS VARCHAR) AS ACCOUNT_NUMBER,
        CAST(NULL AS VARCHAR) AS ACCOUNT_TYPE_DESC,
        CAST(NULL AS VARCHAR) AS ACCOUNT_TYPE_CODE,
        CAST(NULL AS VARCHAR) AS BANK_ABBR_NAME,
        CAST(NULL AS VARCHAR) AS AGENT_OFFICER_ID,
        CAST(NULL AS VARCHAR) AS PENDING_RATE_CHANGE_DATE,
        CAST(NULL AS VARCHAR) AS PENDING_RATE,
        CAST(NULL AS VARCHAR) AS PENDING_PAYMENT,
        CAST(NULL AS VARCHAR) AS SCHEDULE_FREQUENCY_DESC,
        CAST(NULL AS VARCHAR) AS SCHEDULE_TYPE,
        CAST(NULL AS VARCHAR) AS SCHEDULE_TYPE_DESCRIPTION,
        CAST(NULL AS VARCHAR) AS CREATE_DATE,
        CAST(NULL AS VARCHAR) AS LAST_UPDATE_DATE,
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
        existing_relation=("existing_all" if (var('scd_type', 1) | int) == 2 else "lkp_ins_upd_target"),
        natural_keys=['ACCOUNT_NUMBER', 'ACCOUNT_TYPE_CODE', 'BANK_ABBR_NAME', 'SOURCE_SYSTEM_NAME'],
        columns=['DIM_ACCOUNT_ID', 'ACCOUNT_NUMBER', 'ACCOUNT_TYPE_DESC', 'ACCOUNT_TYPE_CODE', 'BANK_ABBR_NAME', 'AGENT_OFFICER_ID', 'PENDING_RATE_CHANGE_DATE', 'PENDING_RATE', 'PENDING_PAYMENT', 'SCHEDULE_FREQUENCY_DESC', 'SCHEDULE_TYPE', 'SCHEDULE_TYPE_DESCRIPTION', 'CREATE_DATE', 'LAST_UPDATE_DATE', 'SOURCE_SYSTEM_NAME'],
        surrogate_key='DIM_ACCOUNT_ID'
    ) }}
)

SELECT * FROM final
