-- Mapping: m_INS_UPD_DIM_CHECKING_ACCOUNT DIM_ACCOUNT insert
-- Mapping: m_INS_UPD_DIM_SAVING_ACCOUNT DIM_ACCOUNT insert
-- Mapping: m_INS_UPD_DIM_CD_ACCOUNT DIM_ACCOUNT insert
-- Mapping: m_INS_UPD_DIM_MASTER_LINE_ACCOUNT DIM_ACCOUNT insert
-- Mapping: m_INS_UPD_DIM_SAFE_DEPOSIT_ACCOUNT DIM_ACCOUNT insert
-- Mapping: m_INS_UPD_DIM_COMMERCIAL_LOAN_ACCOUNT DIM_ACCOUNT insert
-- Mapping: m_INS_UPD_DIM_CONSUMER_LOAN_ACCOUNT DIM_ACCOUNT insert
-- Mapping: m_INSERT_DIM_ACCOUNT_FOR_RES_MTG_LOAN
-- Mapping: m_INS_UPD_DIM_ACCOUNT_FOR_BSA_FCRM
-- Subtype STG2 sources -> incoming hub rows for new subtype keys
-- MTG source/SQ/filter -> CTE mtg_sq
-- BSA source/SQ/filter -> CTE bsa_sq
-- Lookups -> lkp_dim_account, lkp_max_dim_account, lkp_stg1_acctuserdefined_opndta
-- Expressions -> exp_mtg, exp_bsa
-- SCD Type 1 / Type 2 -> CTE final

{{ config(
        materialized='incremental' if (var('scd_type', 1) | int) == 1 else 'table',
        incremental_strategy='merge',
        unique_key=['ACCOUNT_NUMBER', 'ACCOUNT_TYPE_CODE', 'BANK_ABBR_NAME', 'SOURCE_SYSTEM_NAME'],
        on_schema_change='append_new_columns'
    ) }}

WITH
existing AS (
    {% if dim_prior_relation_exists() %}
    SELECT
        DIM_ACCOUNT_ID,
        ACCOUNT_NUMBER,
        ACCOUNT_TYPE_DESC,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME,
        APPLSYSTM_CD,
        CREATE_DATE,
        ACCT_OPENING_CHANNEL_NUMBER,
        BANK_ABBR_NAME,
        ACCOUNT_TYPE_CODE,
        ORIGINAL_BANK_ABBR_NAME,
        REMOTE_DEPOSIT_CAPTURE_YN_FLAG
        {% if (var('scd_type', 1) | int) == 2 %}
        , EFF_START_DATE
        , EFF_END_DATE
        , CURRENT_FLAG
        {% endif %}
    FROM {{ this }}
    {% else %}
    SELECT
        CAST(NULL AS NUMBER) AS DIM_ACCOUNT_ID,
        CAST(NULL AS VARCHAR) AS ACCOUNT_NUMBER,
        CAST(NULL AS VARCHAR) AS ACCOUNT_TYPE_DESC,
        CAST(NULL AS TIMESTAMP) AS LAST_UPDATE_DATE,
        CAST(NULL AS VARCHAR) AS SOURCE_SYSTEM_NAME,
        CAST(NULL AS VARCHAR) AS APPLSYSTM_CD,
        CAST(NULL AS TIMESTAMP) AS CREATE_DATE,
        CAST(NULL AS NUMBER) AS ACCT_OPENING_CHANNEL_NUMBER,
        CAST(NULL AS VARCHAR) AS BANK_ABBR_NAME,
        CAST(NULL AS VARCHAR) AS ACCOUNT_TYPE_CODE,
        CAST(NULL AS VARCHAR) AS ORIGINAL_BANK_ABBR_NAME,
        CAST(NULL AS VARCHAR) AS REMOTE_DEPOSIT_CAPTURE_YN_FLAG
        {% if (var('scd_type', 1) | int) == 2 %}
        , CAST(NULL AS DATE) AS EFF_START_DATE
        , CAST(NULL AS DATE) AS EFF_END_DATE
        , CAST(NULL AS VARCHAR) AS CURRENT_FLAG
        {% endif %}
    WHERE 1 = 0
    {% endif %}
),

checking_new AS (
    SELECT
        s.ACCOUNT_NUMBER,
        s.ACCOUNT_TYPE_DESC,
        s.LAST_UPDATE_DATE,
        s.SOURCE_SYSTEM_NAME,
        s.APPLSYSTM_CD,
        s.CREATE_DATE,
        CAST(NULL AS NUMBER) AS ACCT_OPENING_CHANNEL_NUMBER,
        s.BANK_ABBR_NAME,
        s.ACCOUNT_TYPE_CODE,
        s.ORIGINAL_BANK_ABBR_NAME,
        s.REMOTE_DEPOSIT_CAPTURE_YN AS REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM {{ ref('stg2_dim_checking_account') }} s
    LEFT JOIN existing e
        ON e.ACCOUNT_NUMBER = s.ACCOUNT_NUMBER
       {% if (var('scd_type', 1) | int) == 2 %}
       AND {{ session_as_of_date(active=true, alias='e') }}
       {% endif %}
       AND e.ACCOUNT_TYPE_CODE = s.ACCOUNT_TYPE_CODE
       AND e.BANK_ABBR_NAME = s.BANK_ABBR_NAME
       AND e.SOURCE_SYSTEM_NAME = s.SOURCE_SYSTEM_NAME
    WHERE e.ACCOUNT_NUMBER IS NULL
),

saving_new AS (
    SELECT
        s.ACCOUNT_NUMBER,
        s.ACCOUNT_TYPE_DESC,
        s.LAST_UPDATE_DATE,
        s.SOURCE_SYSTEM_NAME,
        s.APPLSYSTM_CD,
        s.CREATE_DATE,
        CAST(NULL AS NUMBER) AS ACCT_OPENING_CHANNEL_NUMBER,
        s.BANK_ABBR_NAME,
        s.ACCOUNT_TYPE_CODE,
        s.ORIGINAL_BANK_ABBR_NAME,
        s.REMOTE_DEPOSIT_CAPTURE_YN AS REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM {{ ref('stg2_dim_saving_account') }} s
    LEFT JOIN existing e
        ON e.ACCOUNT_NUMBER = s.ACCOUNT_NUMBER
       {% if (var('scd_type', 1) | int) == 2 %}
       AND {{ session_as_of_date(active=true, alias='e') }}
       {% endif %}
       AND e.ACCOUNT_TYPE_CODE = s.ACCOUNT_TYPE_CODE
       AND e.BANK_ABBR_NAME = s.BANK_ABBR_NAME
       AND e.SOURCE_SYSTEM_NAME = s.SOURCE_SYSTEM_NAME
    WHERE e.ACCOUNT_NUMBER IS NULL
),

cd_new AS (
    SELECT
        s.ACCOUNT_NUMBER,
        s.ACCOUNT_TYPE_DESC,
        s.LAST_UPDATE_DATE,
        s.SOURCE_SYSTEM_NAME,
        s.APPLSYSTM_CD,
        s.CREATE_DATE,
        CAST(NULL AS NUMBER) AS ACCT_OPENING_CHANNEL_NUMBER,
        s.BANK_ABBR_NAME,
        s.ACCOUNT_TYPE_CODE,
        s.ORIGINAL_BANK_ABBR_NAME,
        s.REMOTE_DEPOSIT_CAPTURE_YN AS REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM {{ ref('stg2_dim_cd_account') }} s
    LEFT JOIN existing e
        ON e.ACCOUNT_NUMBER = s.ACCOUNT_NUMBER
       {% if (var('scd_type', 1) | int) == 2 %}
       AND {{ session_as_of_date(active=true, alias='e') }}
       {% endif %}
       AND e.ACCOUNT_TYPE_CODE = s.ACCOUNT_TYPE_CODE
       AND e.BANK_ABBR_NAME = s.BANK_ABBR_NAME
       AND e.SOURCE_SYSTEM_NAME = s.SOURCE_SYSTEM_NAME
    WHERE e.ACCOUNT_NUMBER IS NULL
),

master_line_new AS (
    SELECT
        s.ACCOUNT_NUMBER,
        s.ACCOUNT_TYPE_DESC,
        s.LAST_UPDATE_DATE,
        s.SOURCE_SYSTEM_NAME,
        'LOAN ' AS APPLSYSTM_CD,
        s.CREATE_DATE,
        CAST(NULL AS NUMBER) AS ACCT_OPENING_CHANNEL_NUMBER,
        'NYCB' AS BANK_ABBR_NAME,
        s.ACCOUNT_TYPE_CODE,
        'NYCB' AS ORIGINAL_BANK_ABBR_NAME,
        CAST(NULL AS VARCHAR) AS REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM {{ ref('stg2_dim_master_line_account') }} s
    LEFT JOIN existing e
        ON e.ACCOUNT_NUMBER = s.ACCOUNT_NUMBER
       {% if (var('scd_type', 1) | int) == 2 %}
       AND {{ session_as_of_date(active=true, alias='e') }}
       {% endif %}
       AND e.ACCOUNT_TYPE_CODE = s.ACCOUNT_TYPE_CODE
       AND e.BANK_ABBR_NAME = 'NYCB'
       AND e.SOURCE_SYSTEM_NAME = s.SOURCE_SYSTEM_NAME
    WHERE e.ACCOUNT_NUMBER IS NULL
),

safe_deposit_new AS (
    SELECT
        s.ACCOUNT_NUMBER,
        s.ACCOUNT_TYPE_DESC,
        s.LAST_UPDATE_DATE,
        s.SOURCE_SYSTEM_NAME,
        s.APPLSYSTM_CD,
        s.CREATE_DATE,
        CAST(NULL AS NUMBER) AS ACCT_OPENING_CHANNEL_NUMBER,
        s.BANK_ABBR_NAME,
        s.ACCOUNT_TYPE_CODE,
        s.ORIGINAL_BANK_ABBR_NAME,
        CAST(NULL AS VARCHAR) AS REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM {{ ref('stg2_dim_safe_deposit_account') }} s
    LEFT JOIN existing e
        ON e.ACCOUNT_NUMBER = s.ACCOUNT_NUMBER
       {% if (var('scd_type', 1) | int) == 2 %}
       AND {{ session_as_of_date(active=true, alias='e') }}
       {% endif %}
       AND e.ACCOUNT_TYPE_CODE = s.ACCOUNT_TYPE_CODE
       AND e.BANK_ABBR_NAME = s.BANK_ABBR_NAME
       AND e.SOURCE_SYSTEM_NAME = s.SOURCE_SYSTEM_NAME
    WHERE e.ACCOUNT_NUMBER IS NULL
),

commercial_new AS (
    SELECT
        s.ACCOUNT_NUMBER,
        s.ACCOUNT_TYPE_DESC,
        s.LAST_UPDATE_DATE,
        s.SOURCE_SYSTEM_NAME,
        s.APPLSYSTM_CD,
        s.CREATE_DATE,
        CAST(NULL AS NUMBER) AS ACCT_OPENING_CHANNEL_NUMBER,
        s.BANK_ABBR_NAME,
        s.ACCOUNT_TYPE_CODE,
        s.ORIGINAL_BANK_ABBR_NAME,
        CAST(NULL AS VARCHAR) AS REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM {{ ref('stg2_dim_commercial_loan_acct') }} s
    LEFT JOIN existing e
        ON e.ACCOUNT_NUMBER = s.ACCOUNT_NUMBER
       {% if (var('scd_type', 1) | int) == 2 %}
       AND {{ session_as_of_date(active=true, alias='e') }}
       {% endif %}
       AND e.ACCOUNT_TYPE_CODE = s.ACCOUNT_TYPE_CODE
       AND e.BANK_ABBR_NAME = s.BANK_ABBR_NAME
       AND e.SOURCE_SYSTEM_NAME = s.SOURCE_SYSTEM_NAME
    WHERE e.ACCOUNT_NUMBER IS NULL
),

consumer_new AS (
    SELECT
        s.ACCOUNT_NUMBER,
        s.ACCOUNT_TYPE_DESC,
        s.LAST_UPDATE_DATE,
        s.SOURCE_SYSTEM_NAME,
        s.APPLSYSTM_CD,
        s.CREATE_DATE,
        CAST(NULL AS NUMBER) AS ACCT_OPENING_CHANNEL_NUMBER,
        s.BANK_ABBR_NAME,
        s.ACCOUNT_TYPE_CODE,
        s.ORIGINAL_BANK_ABBR_NAME,
        CAST(NULL AS VARCHAR) AS REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM {{ ref('stg2_dim_consumer_loan_acct') }} s
    LEFT JOIN existing e
        ON e.ACCOUNT_NUMBER = s.ACCOUNT_NUMBER
       {% if (var('scd_type', 1) | int) == 2 %}
       AND {{ session_as_of_date(active=true, alias='e') }}
       {% endif %}
       AND e.ACCOUNT_TYPE_CODE = s.ACCOUNT_TYPE_CODE
       AND e.BANK_ABBR_NAME = s.BANK_ABBR_NAME
       AND e.SOURCE_SYSTEM_NAME = s.SOURCE_SYSTEM_NAME
    WHERE e.ACCOUNT_NUMBER IS NULL
),

stg1_acctcommonloan_opndta AS (
    SELECT
        ACCOUNT,
        MAJOR_TYPE,
        MAJOR_DESCRIPTION,
        SOURCE_SYSTEM_NAME,
        ACCOUNT_STATUS,
        ETL_LOAD_DATE,
        AS_OF_DATE
    FROM {{ source('brz', 'stg1_acctcommonloan_opndta') }}
    WHERE ACCOUNT_STATUS NOT IN ('ORIG','APPR') and MAJOR_TYPE IN ('MTG')
AND ETL_LOAD_DATE =
(SELECT MAX(ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctcommonloan_opndta') }}
  WHERE AS_OF_DATE = TO_DATE({{ SESSION_AS_OF_DATE() }}, 'MM/DD/YYYY') )
),

mtg_sq AS (
    SELECT
        ACCOUNT,
        MAJOR_TYPE,
        MAJOR_DESCRIPTION,
        SOURCE_SYSTEM_NAME
    FROM stg1_acctcommonloan_opndta
),

lkp_mtg_dim_account AS (
    SELECT
        ACCOUNT_NUMBER,
        SOURCE_SYSTEM_NAME,
        ACCOUNT_TYPE_CODE,
        BANK_ABBR_NAME
    FROM existing
    WHERE SOURCE_SYSTEM_NAME = 'FISERVOD'
    {% if (var('scd_type', 1) | int) == 2 %}
    AND {{ session_as_of_date(active=true) }}
    {% endif %}
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCOUNT_NUMBER, SOURCE_SYSTEM_NAME, ACCOUNT_TYPE_CODE ORDER BY ACCOUNT_NUMBER, SOURCE_SYSTEM_NAME, ACCOUNT_TYPE_CODE) = 1
),

mtg_new AS (
    SELECT
        TO_VARCHAR(mtg_sq.ACCOUNT) AS ACCOUNT_NUMBER,
        mtg_sq.MAJOR_DESCRIPTION AS ACCOUNT_TYPE_DESC,
        {{ SESSION_START_TIME() }} AS LAST_UPDATE_DATE,
        mtg_sq.SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME,
        'LOAN ' AS APPLSYSTM_CD,
        {{ SESSION_START_TIME() }} AS CREATE_DATE,
        CAST(NULL AS NUMBER) AS ACCT_OPENING_CHANNEL_NUMBER,
        'NYCB' AS BANK_ABBR_NAME,
        mtg_sq.MAJOR_TYPE AS ACCOUNT_TYPE_CODE,
        'NYCB' AS ORIGINAL_BANK_ABBR_NAME,
        CAST(NULL AS VARCHAR) AS REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM mtg_sq
    LEFT JOIN lkp_mtg_dim_account
        ON lkp_mtg_dim_account.ACCOUNT_NUMBER = TO_VARCHAR(mtg_sq.ACCOUNT)
       AND lkp_mtg_dim_account.SOURCE_SYSTEM_NAME = mtg_sq.SOURCE_SYSTEM_NAME
       AND lkp_mtg_dim_account.ACCOUNT_TYPE_CODE = mtg_sq.MAJOR_TYPE
    WHERE lkp_mtg_dim_account.ACCOUNT_NUMBER IS NULL
),

stg1_acctcommon_opndta AS (
    SELECT
        ACCOUNT,
        MAJOR_TYPE,
        MAJOR_DESCRIPTION,
        SOURCE_SYSTEM_NAME,
        ETL_LOAD_DATE
    FROM {{ source('brz', 'stg1_acctcommon_opndta') }}
    WHERE MAJOR_TYPE IN ('GL','RR','RTMT','BKCK')
AND SOURCE_SYSTEM_NAME = 'FISERVOD'
AND ETL_LOAD_DATE = (SELECT MAX(ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctcommon_opndta') }})
),

bsa_sq AS (
    SELECT
        ACCOUNT,
        MAJOR_TYPE,
        MAJOR_DESCRIPTION,
        SOURCE_SYSTEM_NAME
    FROM stg1_acctcommon_opndta
),

lkp_stg1_acctuserdefined_opndta AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE SOURCE_SYSTEM_NAME = 'FISERVOD'
AND USERFIELDCD = '6RDC'
AND ETL_LOAD_DATE = (SELECT MAX(ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

bsa_fmt AS (
    SELECT
        bsa_sq.ACCOUNT,
        TO_VARCHAR(bsa_sq.ACCOUNT) AS ACCOUNT_NUMBER,
        bsa_sq.MAJOR_TYPE AS ACCOUNT_TYPE_CODE,
        bsa_sq.MAJOR_DESCRIPTION AS ACCOUNT_TYPE_DESC,
        bsa_sq.SOURCE_SYSTEM_NAME,
        'NYCB' AS BANK_ABBR_NAME,
        lkp_stg1_acctuserdefined_opndta.VALUE AS REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM bsa_sq
    LEFT JOIN lkp_stg1_acctuserdefined_opndta
        ON lkp_stg1_acctuserdefined_opndta.ACCTNBR = TO_DECIMAL(bsa_sq.ACCOUNT)
),

lkp_bsa_dim_account AS (
    SELECT
        DIM_ACCOUNT_ID,
        ACCOUNT_NUMBER,
        ACCOUNT_TYPE_CODE,
        ACCOUNT_TYPE_DESC,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME,
        APPLSYSTM_CD,
        CREATE_DATE,
        ACCT_OPENING_CHANNEL_NUMBER,
        BANK_ABBR_NAME,
        ORIGINAL_BANK_ABBR_NAME,
        REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM existing
    WHERE SOURCE_SYSTEM_NAME = 'FISERVOD'
    {% if (var('scd_type', 1) | int) == 2 %}
    AND {{ session_as_of_date(active=true) }}
    {% endif %}
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE ORDER BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE) = 1
),

bsa_classified AS (
    SELECT
        bsa_fmt.*,
        lkp_bsa_dim_account.DIM_ACCOUNT_ID AS EXISTING_DIM_ACCOUNT_ID,
        lkp_bsa_dim_account.ACCOUNT_TYPE_DESC AS EXISTING_ACCOUNT_TYPE_DESC,
        lkp_bsa_dim_account.LAST_UPDATE_DATE AS EXISTING_LAST_UPDATE_DATE,
        lkp_bsa_dim_account.APPLSYSTM_CD AS EXISTING_APPLSYSTM_CD,
        lkp_bsa_dim_account.CREATE_DATE AS EXISTING_CREATE_DATE,
        lkp_bsa_dim_account.ACCT_OPENING_CHANNEL_NUMBER AS EXISTING_ACCT_OPENING_CHANNEL_NUMBER,
        lkp_bsa_dim_account.ORIGINAL_BANK_ABBR_NAME AS EXISTING_ORIGINAL_BANK_ABBR_NAME,
        CASE
            WHEN lkp_bsa_dim_account.DIM_ACCOUNT_ID IS NULL THEN 1
            ELSE 2
        END AS ROUTE_FLAG
    FROM bsa_fmt
    LEFT JOIN lkp_bsa_dim_account
        ON lkp_bsa_dim_account.ACCOUNT_NUMBER = bsa_fmt.ACCOUNT_NUMBER
       AND lkp_bsa_dim_account.ACCOUNT_TYPE_CODE = bsa_fmt.ACCOUNT_TYPE_CODE
),

new_rows AS (
    SELECT * FROM checking_new
    UNION ALL SELECT * FROM saving_new
    UNION ALL SELECT * FROM cd_new
    UNION ALL SELECT * FROM master_line_new
    UNION ALL SELECT * FROM safe_deposit_new
    UNION ALL SELECT * FROM commercial_new
    UNION ALL SELECT * FROM consumer_new
    UNION ALL SELECT * FROM mtg_new
    UNION ALL
    SELECT
        ACCOUNT_NUMBER,
        ACCOUNT_TYPE_DESC,
        {{ SESSION_START_TIME() }} AS LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME,
        CASE
            WHEN ACCOUNT_TYPE_CODE = 'GL' THEN 'GL   '
            WHEN ACCOUNT_TYPE_CODE = 'RR' THEN 'RR   '
            WHEN ACCOUNT_TYPE_CODE = 'RTMT' THEN 'RTMT '
            WHEN ACCOUNT_TYPE_CODE = 'BKCK' THEN 'BKCK '
            ELSE NULL
        END AS APPLSYSTM_CD,
        {{ SESSION_START_TIME() }} AS CREATE_DATE,
        CAST(NULL AS NUMBER) AS ACCT_OPENING_CHANNEL_NUMBER,
        BANK_ABBR_NAME,
        ACCOUNT_TYPE_CODE,
        'NYCB' AS ORIGINAL_BANK_ABBR_NAME,
        REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM bsa_classified
    WHERE ROUTE_FLAG = 1
),

lkp_max_dim_account AS (
    SELECT MAX(DIM_ACCOUNT_ID) AS DIM_ACCOUNT_ID
    FROM existing
),

numbered AS (
    SELECT
        new_rows.*,
        ROW_NUMBER() OVER (ORDER BY SOURCE_SYSTEM_NAME, ACCOUNT_TYPE_CODE, BANK_ABBR_NAME, ACCOUNT_NUMBER) AS NEXTVAL,
        lkp_max_dim_account.DIM_ACCOUNT_ID AS V_MAX_DIM_ACCOUNT_ID
    FROM new_rows
    LEFT JOIN lkp_max_dim_account ON 1 = 1
),

insert_rows AS (
    SELECT
        V_MAX_DIM_ACCOUNT_ID + NEXTVAL AS DIM_ACCOUNT_ID,
        ACCOUNT_NUMBER,
        ACCOUNT_TYPE_DESC,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME,
        APPLSYSTM_CD,
        CREATE_DATE,
        ACCT_OPENING_CHANNEL_NUMBER,
        BANK_ABBR_NAME,
        ACCOUNT_TYPE_CODE,
        ORIGINAL_BANK_ABBR_NAME,
        REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM numbered
),

bsa_update_rows AS (
    SELECT
        EXISTING_DIM_ACCOUNT_ID AS DIM_ACCOUNT_ID,
        ACCOUNT_NUMBER,
        EXISTING_ACCOUNT_TYPE_DESC AS ACCOUNT_TYPE_DESC,
        EXISTING_LAST_UPDATE_DATE AS LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME,
        EXISTING_APPLSYSTM_CD AS APPLSYSTM_CD,
        EXISTING_CREATE_DATE AS CREATE_DATE,
        EXISTING_ACCT_OPENING_CHANNEL_NUMBER AS ACCT_OPENING_CHANNEL_NUMBER,
        BANK_ABBR_NAME,
        ACCOUNT_TYPE_CODE,
        EXISTING_ORIGINAL_BANK_ABBR_NAME AS ORIGINAL_BANK_ABBR_NAME,
        REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM bsa_classified
    WHERE ROUTE_FLAG = 2
),

unchanged_rows AS (
    SELECT
        existing.DIM_ACCOUNT_ID,
        existing.ACCOUNT_NUMBER,
        existing.ACCOUNT_TYPE_DESC,
        existing.LAST_UPDATE_DATE,
        existing.SOURCE_SYSTEM_NAME,
        existing.APPLSYSTM_CD,
        existing.CREATE_DATE,
        existing.ACCT_OPENING_CHANNEL_NUMBER,
        existing.BANK_ABBR_NAME,
        existing.ACCOUNT_TYPE_CODE,
        existing.ORIGINAL_BANK_ABBR_NAME,
        existing.REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM existing
    WHERE NOT EXISTS (
        SELECT 1
        FROM bsa_update_rows u
        WHERE u.ACCOUNT_NUMBER = existing.ACCOUNT_NUMBER
          AND u.ACCOUNT_TYPE_CODE = existing.ACCOUNT_TYPE_CODE
          AND u.SOURCE_SYSTEM_NAME = existing.SOURCE_SYSTEM_NAME
    )
),

incoming AS (
    SELECT * FROM insert_rows
    UNION ALL
    SELECT * FROM bsa_update_rows
),

final AS (
    {{ scd_apply(
        incoming_relation='incoming',
        unchanged_relation='unchanged_rows',
        existing_relation='existing',
        natural_keys=['ACCOUNT_NUMBER', 'ACCOUNT_TYPE_CODE', 'BANK_ABBR_NAME', 'SOURCE_SYSTEM_NAME'],
        columns=['DIM_ACCOUNT_ID', 'ACCOUNT_NUMBER', 'ACCOUNT_TYPE_DESC', 'LAST_UPDATE_DATE', 'SOURCE_SYSTEM_NAME', 'APPLSYSTM_CD', 'CREATE_DATE', 'ACCT_OPENING_CHANNEL_NUMBER', 'BANK_ABBR_NAME', 'ACCOUNT_TYPE_CODE', 'ORIGINAL_BANK_ABBR_NAME', 'REMOTE_DEPOSIT_CAPTURE_YN_FLAG'],
        surrogate_key='DIM_ACCOUNT_ID'
    ) }}
)

SELECT * FROM final
