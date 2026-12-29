-- Mapping: m_INS_UPD_DIM_SAFE_DEPOSIT_ACCOUNT
-- Source STG2 -> CTE stg2 / SQ
-- Lookup LKP_DIM_SAFE_DEPOSIT_ACCOUNT -> CTE lkp_ins_upd_target
-- Lookup LKP_MAX_DIM_ACCOUNT -> CTE lkp_max_dim_account
-- Expression dimension key -> CTE exp_dimension_key
-- Router NewLookupRow 1/2/0 -> CTE classified, insert_rows, update_rows
-- SCD Type 1 / Type 2 -> CTE final via scd_type_1 / scd_type_2
-- Target: DIM_SAFE_DEPOSIT_ACCOUNT

{{ config(
        materialized='incremental' if (var('scd_type', 1) | int) == 1 else 'table',
        incremental_strategy='merge',
        unique_key=['ACCOUNT_NUMBER', 'BOX_NUMBER'],
        on_schema_change='append_new_columns'
    ) }}

WITH
stg2 AS (
    SELECT
        ACCOUNT_NUMBER,
        BRANCH_NUMBER,
        BOX_NUMBER,
        CIF_KEY,
        ACCOUNT_TYPE_DESC,
        NULL AS OSB_OWNED_YN_FLAG, -- STG2 insert mapping left OSB_OWNED_YN_FLAG unmapped
        NULL AS ACCOUNT_OPEN_DATE, -- STG2 insert mapping left ACCOUNT_OPEN_DATE unmapped
        NULL AS ACCOUNT_CLOSE_DATE, -- STG2 insert mapping left ACCOUNT_CLOSE_DATE unmapped
        NULL AS PREPAID_RENT, -- STG2 insert mapping left PREPAID_RENT unmapped
        LAST_BILL_DATE,
        NULL AS LAST_PAID_AMOUNT, -- STG2 insert mapping left LAST_PAID_AMOUNT unmapped
        NULL AS LAST_PAID_DATE, -- STG2 insert mapping left LAST_PAID_DATE unmapped
        AUTO_PAY_ACCOUNT_NUMBER,
        AUTO_PAY_ACCOUNT_TYPE,
        AUTO_PAY_ACCOUNT_TYPE_DESC,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME,
        APPLSYSTM_CD,
        BANK_ABBR_NAME,
        ACCOUNT_TYPE_CODE,
        ORIGINAL_BANK_ABBR_NAME
    FROM {{ ref('stg2_dim_safe_deposit_account') }}
),

sq AS (
    SELECT
        ACCOUNT_NUMBER,
        BRANCH_NUMBER,
        BOX_NUMBER,
        CIF_KEY,
        ACCOUNT_TYPE_DESC,
        OSB_OWNED_YN_FLAG,
        ACCOUNT_OPEN_DATE,
        ACCOUNT_CLOSE_DATE,
        PREPAID_RENT,
        LAST_BILL_DATE,
        LAST_PAID_AMOUNT,
        LAST_PAID_DATE,
        AUTO_PAY_ACCOUNT_NUMBER,
        AUTO_PAY_ACCOUNT_TYPE,
        AUTO_PAY_ACCOUNT_TYPE_DESC,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME,
        APPLSYSTM_CD,
        BANK_ABBR_NAME,
        ACCOUNT_TYPE_CODE,
        ORIGINAL_BANK_ABBR_NAME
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
        BOX_NUMBER,
        CIF_KEY,
        LAST_BILL_DATE,
        AUTO_PAY_ACCOUNT_NUMBER,
        AUTO_PAY_ACCOUNT_TYPE,
        AUTO_PAY_ACCOUNT_TYPE_DESC,
        BRANCH_NUMBER,
        ACCOUNT_TYPE_DESC,
        CREATE_DATE,
        APPLSYSTM_CD,
        ORIGINAL_BANK_ABBR_NAME
    FROM {{ this }}
    WHERE SOURCE_SYSTEM_NAME = 'FISERVOD'
    {% if (var('scd_type', 1) | int) == 2 %}
    AND {{ session_as_of_date(active=true) }}
    {% endif %}
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCOUNT_NUMBER, BOX_NUMBER ORDER BY ACCOUNT_NUMBER, BOX_NUMBER) = 1
    {% else %}
    SELECT
        CAST(NULL AS VARCHAR) AS DIM_ACCOUNT_ID, CAST(NULL AS VARCHAR) AS ACCOUNT_NUMBER, CAST(NULL AS VARCHAR) AS BOX_NUMBER, CAST(NULL AS VARCHAR) AS CIF_KEY, CAST(NULL AS VARCHAR) AS LAST_BILL_DATE, CAST(NULL AS VARCHAR) AS AUTO_PAY_ACCOUNT_NUMBER, CAST(NULL AS VARCHAR) AS AUTO_PAY_ACCOUNT_TYPE, CAST(NULL AS VARCHAR) AS AUTO_PAY_ACCOUNT_TYPE_DESC, CAST(NULL AS VARCHAR) AS BRANCH_NUMBER, CAST(NULL AS VARCHAR) AS ACCOUNT_TYPE_DESC, CAST(NULL AS VARCHAR) AS CREATE_DATE, CAST(NULL AS VARCHAR) AS APPLSYSTM_CD, CAST(NULL AS VARCHAR) AS ORIGINAL_BANK_ABBR_NAME
    WHERE 1 = 0
    {% endif %}
),

classified AS (
    SELECT
        sq.*,
        lkp_ins_upd_target.DIM_ACCOUNT_ID AS EXISTING_DIM_ACCOUNT_ID,
        CASE
            WHEN lkp_ins_upd_target.ACCOUNT_NUMBER IS NULL THEN 1
            WHEN sq.CIF_KEY IS DISTINCT FROM lkp_ins_upd_target.CIF_KEY OR sq.LAST_BILL_DATE IS DISTINCT FROM lkp_ins_upd_target.LAST_BILL_DATE OR sq.AUTO_PAY_ACCOUNT_NUMBER IS DISTINCT FROM lkp_ins_upd_target.AUTO_PAY_ACCOUNT_NUMBER OR sq.AUTO_PAY_ACCOUNT_TYPE IS DISTINCT FROM lkp_ins_upd_target.AUTO_PAY_ACCOUNT_TYPE OR sq.AUTO_PAY_ACCOUNT_TYPE_DESC IS DISTINCT FROM lkp_ins_upd_target.AUTO_PAY_ACCOUNT_TYPE_DESC THEN 2
            ELSE 0
        END AS NEWLOOKUPROW
    FROM sq
    LEFT JOIN lkp_ins_upd_target
        ON lkp_ins_upd_target.ACCOUNT_NUMBER = sq.ACCOUNT_NUMBER AND lkp_ins_upd_target.BOX_NUMBER = sq.BOX_NUMBER
),

exp_dimension_key_vars AS (
    SELECT
        classified.*,
        lkp_max_dim_account.DIM_ACCOUNT_ID AS V_MAX_DIM_ACCOUNT_ID,
        ROW_NUMBER() OVER (PARTITION BY CASE WHEN classified.NEWLOOKUPROW = 1 THEN 1 ELSE 0 END ORDER BY classified.ACCOUNT_NUMBER, classified.BOX_NUMBER) AS NEXTVAL
    FROM classified
    LEFT JOIN lkp_max_dim_account ON 1 = 1
),

exp_dimension_key AS (
    SELECT
        exp_dimension_key_vars.*,
        exp_dimension_key_vars.V_MAX_DIM_ACCOUNT_ID + exp_dimension_key_vars.NEXTVAL AS O_DIM_ACCOUNT_ID
    FROM exp_dimension_key_vars
),

insert_rows AS (
    SELECT
        exp_dimension_key.O_DIM_ACCOUNT_ID AS DIM_ACCOUNT_ID,
        sq.ACCOUNT_NUMBER AS ACCOUNT_NUMBER,
        sq.BRANCH_NUMBER AS BRANCH_NUMBER,
        sq.BOX_NUMBER AS BOX_NUMBER,
        sq.ACCOUNT_TYPE_DESC AS ACCOUNT_TYPE_DESC,
        sq.CIF_KEY AS CIF_KEY,
        sq.LAST_BILL_DATE AS LAST_BILL_DATE,
        sq.AUTO_PAY_ACCOUNT_NUMBER AS AUTO_PAY_ACCOUNT_NUMBER,
        sq.AUTO_PAY_ACCOUNT_TYPE AS AUTO_PAY_ACCOUNT_TYPE,
        sq.AUTO_PAY_ACCOUNT_TYPE_DESC AS AUTO_PAY_ACCOUNT_TYPE_DESC,
        sq.CREATE_DATE AS CREATE_DATE,
        sq.LAST_UPDATE_DATE AS LAST_UPDATE_DATE,
        sq.SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME,
        sq.APPLSYSTM_CD AS APPLSYSTM_CD,
        sq.BANK_ABBR_NAME AS BANK_ABBR_NAME,
        sq.ACCOUNT_TYPE_CODE AS ACCOUNT_TYPE_CODE,
        sq.ORIGINAL_BANK_ABBR_NAME AS ORIGINAL_BANK_ABBR_NAME
    FROM exp_dimension_key sq
    LEFT JOIN lkp_ins_upd_target
        ON lkp_ins_upd_target.ACCOUNT_NUMBER = sq.ACCOUNT_NUMBER AND lkp_ins_upd_target.BOX_NUMBER = sq.BOX_NUMBER
    WHERE sq.NEWLOOKUPROW = 1
),

update_rows AS (
    SELECT
        lkp_ins_upd_target.DIM_ACCOUNT_ID AS DIM_ACCOUNT_ID,
        sq.ACCOUNT_NUMBER AS ACCOUNT_NUMBER,
        lkp_ins_upd_target.BRANCH_NUMBER AS BRANCH_NUMBER,
        lkp_ins_upd_target.BOX_NUMBER AS BOX_NUMBER,
        lkp_ins_upd_target.ACCOUNT_TYPE_DESC AS ACCOUNT_TYPE_DESC,
        sq.CIF_KEY AS CIF_KEY,
        sq.LAST_BILL_DATE AS LAST_BILL_DATE,
        sq.AUTO_PAY_ACCOUNT_NUMBER AS AUTO_PAY_ACCOUNT_NUMBER,
        sq.AUTO_PAY_ACCOUNT_TYPE AS AUTO_PAY_ACCOUNT_TYPE,
        sq.AUTO_PAY_ACCOUNT_TYPE_DESC AS AUTO_PAY_ACCOUNT_TYPE_DESC,
        lkp_ins_upd_target.CREATE_DATE AS CREATE_DATE,
        sq.LAST_UPDATE_DATE AS LAST_UPDATE_DATE,
        sq.SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME,
        lkp_ins_upd_target.APPLSYSTM_CD AS APPLSYSTM_CD,
        sq.BANK_ABBR_NAME AS BANK_ABBR_NAME,
        sq.ACCOUNT_TYPE_CODE AS ACCOUNT_TYPE_CODE,
        lkp_ins_upd_target.ORIGINAL_BANK_ABBR_NAME AS ORIGINAL_BANK_ABBR_NAME
    FROM exp_dimension_key sq
    INNER JOIN lkp_ins_upd_target
        ON lkp_ins_upd_target.ACCOUNT_NUMBER = sq.ACCOUNT_NUMBER AND lkp_ins_upd_target.BOX_NUMBER = sq.BOX_NUMBER
    WHERE sq.NEWLOOKUPROW = 2
),

unchanged_rows AS (
    SELECT
        lkp_ins_upd_target.DIM_ACCOUNT_ID AS DIM_ACCOUNT_ID,
        lkp_ins_upd_target.ACCOUNT_NUMBER AS ACCOUNT_NUMBER,
        lkp_ins_upd_target.BRANCH_NUMBER AS BRANCH_NUMBER,
        lkp_ins_upd_target.BOX_NUMBER AS BOX_NUMBER,
        lkp_ins_upd_target.ACCOUNT_TYPE_DESC AS ACCOUNT_TYPE_DESC,
        lkp_ins_upd_target.CIF_KEY AS CIF_KEY,
        lkp_ins_upd_target.LAST_BILL_DATE AS LAST_BILL_DATE,
        lkp_ins_upd_target.AUTO_PAY_ACCOUNT_NUMBER AS AUTO_PAY_ACCOUNT_NUMBER,
        lkp_ins_upd_target.AUTO_PAY_ACCOUNT_TYPE AS AUTO_PAY_ACCOUNT_TYPE,
        lkp_ins_upd_target.AUTO_PAY_ACCOUNT_TYPE_DESC AS AUTO_PAY_ACCOUNT_TYPE_DESC,
        lkp_ins_upd_target.CREATE_DATE AS CREATE_DATE,
        lkp_ins_upd_target.LAST_UPDATE_DATE AS LAST_UPDATE_DATE,
        lkp_ins_upd_target.SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME,
        lkp_ins_upd_target.APPLSYSTM_CD AS APPLSYSTM_CD,
        lkp_ins_upd_target.BANK_ABBR_NAME AS BANK_ABBR_NAME,
        lkp_ins_upd_target.ACCOUNT_TYPE_CODE AS ACCOUNT_TYPE_CODE,
        lkp_ins_upd_target.ORIGINAL_BANK_ABBR_NAME AS ORIGINAL_BANK_ABBR_NAME
    FROM lkp_ins_upd_target
    WHERE NOT EXISTS (
        SELECT 1
        FROM classified
        WHERE classified.ACCOUNT_NUMBER = lkp_ins_upd_target.ACCOUNT_NUMBER AND classified.BOX_NUMBER = lkp_ins_upd_target.BOX_NUMBER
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
        CAST(NULL AS VARCHAR) AS BRANCH_NUMBER,
        CAST(NULL AS VARCHAR) AS BOX_NUMBER,
        CAST(NULL AS VARCHAR) AS ACCOUNT_TYPE_DESC,
        CAST(NULL AS VARCHAR) AS CIF_KEY,
        CAST(NULL AS VARCHAR) AS LAST_BILL_DATE,
        CAST(NULL AS VARCHAR) AS AUTO_PAY_ACCOUNT_NUMBER,
        CAST(NULL AS VARCHAR) AS AUTO_PAY_ACCOUNT_TYPE,
        CAST(NULL AS VARCHAR) AS AUTO_PAY_ACCOUNT_TYPE_DESC,
        CAST(NULL AS VARCHAR) AS CREATE_DATE,
        CAST(NULL AS VARCHAR) AS LAST_UPDATE_DATE,
        CAST(NULL AS VARCHAR) AS SOURCE_SYSTEM_NAME,
        CAST(NULL AS VARCHAR) AS APPLSYSTM_CD,
        CAST(NULL AS VARCHAR) AS BANK_ABBR_NAME,
        CAST(NULL AS VARCHAR) AS ACCOUNT_TYPE_CODE,
        CAST(NULL AS VARCHAR) AS ORIGINAL_BANK_ABBR_NAME,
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
        natural_keys=['ACCOUNT_NUMBER', 'BOX_NUMBER'],
        columns=['DIM_ACCOUNT_ID', 'ACCOUNT_NUMBER', 'BRANCH_NUMBER', 'BOX_NUMBER', 'ACCOUNT_TYPE_DESC', 'CIF_KEY', 'LAST_BILL_DATE', 'AUTO_PAY_ACCOUNT_NUMBER', 'AUTO_PAY_ACCOUNT_TYPE', 'AUTO_PAY_ACCOUNT_TYPE_DESC', 'CREATE_DATE', 'LAST_UPDATE_DATE', 'SOURCE_SYSTEM_NAME', 'APPLSYSTM_CD', 'BANK_ABBR_NAME', 'ACCOUNT_TYPE_CODE', 'ORIGINAL_BANK_ABBR_NAME'],
        surrogate_key='DIM_ACCOUNT_ID'
    ) }}
)

SELECT * FROM final
