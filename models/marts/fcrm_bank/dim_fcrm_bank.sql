-- Mapping: m_INSERT_DIM_FCRM_BANK_BENEFICIARY_BANK
-- Mapping: m_INSERT_DIM_FCRM_BANK_ORIGINATOR_BANK
-- Mapping: m_INSERT_DIM_FCRM_BANK_INSTRUCTING_BANK
-- Mapping: m_INSERT_DIM_FCRM_BANK_INTERMEDIARY_BANK
-- Source STG1_D010069_DOVETAIL_TXN_FILE -> CTE stg1_d010069_dovetail_txn_file
-- Source Qualifier -> CTE sq_stg1_d010069_dovetail_txn_file
-- Filter FIL_REMOVE_NULL_BANKS -> CTE bank_names
-- Lookup LKP_DIM_FCRM_BANK_NAME -> CTE lkp_dim_fcrm_bank_name
-- Filter FIL_KEEP_UNIQUE_RECORDS NewLookupRow=1 -> CTE new_banks
-- Lookup LKP_DIM_FCRM_BANK MAX id -> CTE lkp_dim_fcrm_bank
-- Expression EXP_FORMAT_DATA -> CTE exp_format_data_vars / exp_format_data
-- Target DIM_FCRM_BANK insert-only -> CTE final

{{
    config(
        materialized='incremental',
        incremental_strategy='append'
    )
}}

WITH
-- Source qualifier sq_stg1_d010069_dovetail_txn_file: source filter stays on the read, and only the qualifier ports are projected.
sq_stg1_d010069_dovetail_txn_file AS (
    SELECT
        BENEFICIARY_BANK,
        ORIGINATOR_BANK,
        INSTRUCTING_BANK,
        INTERMEDIARY_BANK
    FROM {{ source('brz', 'stg1_d010069_dovetail_txn_file') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX(ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_d010069_dovetail_txn_file') }} WHERE AS_OF_DATE = TO_DATE({{ SESSION_AS_OF_DATE() }}, 'MM/DD/YYYY') )
),

-- FIL_REMOVE_NULL_BANKS keeps a bank name only when that mapping column is not null.
bank_names AS (
    SELECT BENEFICIARY_BANK AS FCRM_BANK_NAME
    FROM sq_stg1_d010069_dovetail_txn_file
    WHERE BENEFICIARY_BANK IS NOT NULL
    UNION ALL
    SELECT ORIGINATOR_BANK AS FCRM_BANK_NAME
    FROM sq_stg1_d010069_dovetail_txn_file
    WHERE ORIGINATOR_BANK IS NOT NULL
    UNION ALL
    SELECT INSTRUCTING_BANK AS FCRM_BANK_NAME
    FROM sq_stg1_d010069_dovetail_txn_file
    WHERE INSTRUCTING_BANK IS NOT NULL
    UNION ALL
    SELECT INTERMEDIARY_BANK AS FCRM_BANK_NAME
    FROM sq_stg1_d010069_dovetail_txn_file
    WHERE INTERMEDIARY_BANK IS NOT NULL
),

lkp_dim_fcrm_bank_name AS (
    SELECT
        FCRM_BANK_NAME
    FROM {% if is_incremental() %}{{ this }}{% else %}(SELECT CAST(NULL AS VARCHAR) AS FCRM_BANK_NAME WHERE 1 = 0){% endif %}
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY FCRM_BANK_NAME ORDER BY FCRM_BANK_NAME) = 1
),

-- FIL_KEEP_UNIQUE_RECORDS keeps names with no matching DIM_FCRM_BANK lookup row.
new_banks AS (
    SELECT DISTINCT
        bank_names.FCRM_BANK_NAME
    FROM bank_names
    LEFT JOIN lkp_dim_fcrm_bank_name
        ON lkp_dim_fcrm_bank_name.FCRM_BANK_NAME = bank_names.FCRM_BANK_NAME
    WHERE lkp_dim_fcrm_bank_name.FCRM_BANK_NAME IS NULL
),

lkp_dim_fcrm_bank AS (
    SELECT MAX(DIM_FCRM_BANK_ID) AS DIM_FCRM_BANK_ID
    FROM {% if is_incremental() %}{{ this }}{% else %}(SELECT CAST(NULL AS NUMBER) AS DIM_FCRM_BANK_ID WHERE 1 = 0){% endif %}
),

exp_format_data_vars AS (
    SELECT
        new_banks.FCRM_BANK_NAME,
        ROW_NUMBER() OVER (ORDER BY new_banks.FCRM_BANK_NAME) AS NEXTVAL,
        lkp_dim_fcrm_bank.DIM_FCRM_BANK_ID AS V_LKP_DIM_FCRM_BANK_ID
    FROM new_banks
    LEFT JOIN lkp_dim_fcrm_bank ON 1 = 1
),

-- EXP_FORMAT_DATA: IIF(ISNULL(max id), NEXTVAL, max id + NEXTVAL).
exp_format_data AS (
    SELECT
        exp_format_data_vars.*,
        CASE
            WHEN exp_format_data_vars.V_LKP_DIM_FCRM_BANK_ID IS NULL THEN exp_format_data_vars.NEXTVAL
            ELSE exp_format_data_vars.V_LKP_DIM_FCRM_BANK_ID + exp_format_data_vars.NEXTVAL
        END AS DIM_FCRM_BANK_ID,
        {{ SESSION_START_TIME() }} AS CREATE_DATE,
        'DOVETAIL' AS SOURCE_SYSTEM_NAME
    FROM exp_format_data_vars
),

-- Target column order from DIM_FCRM_BANK.
final AS (
    SELECT
        exp_format_data.DIM_FCRM_BANK_ID AS DIM_FCRM_BANK_ID,
        exp_format_data.FCRM_BANK_NAME AS FCRM_BANK_NAME,
        exp_format_data.CREATE_DATE AS CREATE_DATE,
        exp_format_data.SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME
    FROM exp_format_data
)

SELECT * FROM final
