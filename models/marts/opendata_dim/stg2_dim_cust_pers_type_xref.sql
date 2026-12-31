-- Workflow: wf_DIM_CUSTOMER_PERSON_TYPE_XREF
-- Mapping: m_INSERT_STG2_DIM_CUST_PERS_TYPE_XREF
-- Target: STG2_DIM_CUST_PERS_TYPE_XREF
-- Session truncates the Stage 2 table, then inserts valid lookup rows.
--
-- Read order:
--   1. Latest STG1_PERSPERSTYP_OPNDTA load
--   2. Customer number = TO_CHAR(PERSNBR)
--   3. Lookup DIM_CUSTOMER and DIM_PERSON_TYPE_VW
--   4. Keep rows where both lookup ids are not 0

{{ config(materialized='table') }}

WITH
-- Source qualifier: latest person-type load only.
sq_stg1_persperstyp_opndta AS (
    SELECT
        PERSNBR,
        EFFDATE,
        PERSTYPCD,
        INACTIVEDATE
    FROM {{ ref('stg1_persperstyp_opndta') }}
    WHERE ETL_LOAD_DATE = (
        SELECT MAX(ETL_LOAD_DATE)
        FROM {{ ref('stg1_persperstyp_opndta') }}
    )
),

-- EXP_FORMAT_LOOKUP: CUSTOMER_NUMBER = TO_CHAR(PERSNBR)
exp_format_lookup AS (
    SELECT
        sq_stg1_persperstyp_opndta.*,
        TO_VARCHAR(PERSNBR) AS CUSTOMER_NUMBER
    FROM sq_stg1_persperstyp_opndta
),

-- LKP_DIM_CUSTOMER
-- Filter: current FISERVOD person customers. Condition: CUSTOMER_NUMBER = I_CUSTOMER_NUMBER
lkp_dim_customer AS (
    SELECT
        CUSTOMER_NUMBER,
        DIM_CUSTOMER_ID
    FROM {{ source('dimdw', 'dim_customer') }}
    WHERE current_record_yn = 'Y'
      AND source_system_name = 'FISERVOD'
      AND business_customer_yn_flag = 'N'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY CUSTOMER_NUMBER ORDER BY CUSTOMER_NUMBER) = 1
),

-- LKP_DIM_PERSON_TYPE_VW
-- Condition: PERSON_TYPE_CODE = PERSTYPCD
lkp_dim_person_type_vw AS (
    SELECT
        PERSON_TYPE_CODE,
        DIM_PERSON_TYPE_V_ID
    FROM {{ source('dimdw', 'dim_person_type_vw') }}
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY PERSON_TYPE_CODE ORDER BY PERSON_TYPE_CODE) = 1
),

lookup_joined AS (
    SELECT
        exp_format_lookup.EFFDATE,
        exp_format_lookup.INACTIVEDATE,
        lkp_dim_customer.DIM_CUSTOMER_ID,
        lkp_dim_person_type_vw.DIM_PERSON_TYPE_V_ID
    FROM exp_format_lookup
    LEFT JOIN lkp_dim_customer
        ON lkp_dim_customer.CUSTOMER_NUMBER = exp_format_lookup.CUSTOMER_NUMBER
    LEFT JOIN lkp_dim_person_type_vw
        ON lkp_dim_person_type_vw.PERSON_TYPE_CODE = exp_format_lookup.PERSTYPCD
),

-- EXP_FORMAT_DATA
exp_format_data AS (
    SELECT
        DIM_CUSTOMER_ID,
        DIM_PERSON_TYPE_V_ID,
        EFFDATE AS EFFECTIVE_DATE,
        INACTIVEDATE AS INACTIVE_DATE,
        {{ SESSION_START_TIME() }} AS CREATE_DATE,
        {{ SESSION_START_TIME() }} AS LAST_UPDATE_DATE,
        'FISERVOD' AS SOURCE_SYSTEM_NAME
    FROM lookup_joined
),

-- Router VALID_RECORD: DIM_CUSTOMER_ID <> 0 AND DIM_PERSON_TYPE_V_ID <> 0
valid_record AS (
    SELECT
        DIM_CUSTOMER_ID,
        DIM_PERSON_TYPE_V_ID,
        EFFECTIVE_DATE,
        INACTIVE_DATE,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME
    FROM exp_format_data
    WHERE DIM_CUSTOMER_ID <> 0
      AND DIM_PERSON_TYPE_V_ID <> 0
)

SELECT * FROM valid_record
