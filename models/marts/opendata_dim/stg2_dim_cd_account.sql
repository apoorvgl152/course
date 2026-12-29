-- Mapping: m_INSERT_STG2_DIM_CD_ACCOUNT
-- Target: STG2_DIM_CD_ACCOUNT
-- Source STG1_ACCTCOMMONDEPOSIT_OPNDTA -> CTE stg1_acctcommondeposit_opndta
-- Source Qualifier SQ_STG1_ACCTCOMMONDEPOSIT_OPNDTA -> CTE sq_stg1_acctcommondeposit_opndta
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_OSOF -> CTE lkp_stg1_acctuserdefined_opndta_osof
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_CSOF -> CTE lkp_stg1_acctuserdefined_opndta_csof
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_BSOF -> CTE lkp_stg1_acctuserdefined_opndta_bsof
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_OPOA -> CTE lkp_stg1_acctuserdefined_opndta_opoa
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_CPOA -> CTE lkp_stg1_acctuserdefined_opndta_cpoa
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_BPOA -> CTE lkp_stg1_acctuserdefined_opndta_bpoa
-- Lookup LKP_STG1_INT_HIST_INFO_OPNDTA -> CTE lkp_stg1_int_hist_info_opndta
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA -> CTE lkp_stg1_acctuserdefined_opndta
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_WASC -> CTE lkp_stg1_acctuserdefined_opndta_wasc
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_DADD -> CTE lkp_stg1_acctuserdefined_opndta_dadd
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_BDD -> CTE lkp_stg1_acctuserdefined_opndta_bdd
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_RDC -> CTE lkp_stg1_acctuserdefined_opndta_rdc
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_OSOF LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_CSOF LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_BSOF LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_OPOA LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_CPOA LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_BPOA LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_INT_HIST_INFO_OPNDTA LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_WASC LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_DADD LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_BDD LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_RDC LEFT JOIN in CTE sq_joined
-- Expression EXP_FORMAT_COULMNS -> CTE exp_format_coulmns
-- Final target column order -> CTE final

{{
    config(
        materialized='table'
    )
}}

WITH
stg1_acctcommondeposit_opndta AS (
    SELECT
        ACCTCOMMONACCOUNT,
        MAJOR_TYPE,
        MAJOR_DESCRIPTION,
        INTMETHCD,
        INT_BASE,
        ACCT_CYCLE_CD,
        EARNINGS_CAL_PERIOD_CODE,
        ORIG_PERSON,
        ACCT_STMT_CYCLE_CD,
        ACCT_STMT_CYCLE_DESC,
        RETIREMENT_YN,
        ACCOUNT_STATUS,
        ETL_LOAD_DATE,
        SOURCE_SYSTEM_NAME
    FROM {{ source('brz', 'stg1_acctcommondeposit_opndta') }}
    WHERE ACCOUNT_STATUS NOT IN ('ORIG',  'APPR') and MAJOR_TYPE IN ('TD') 
AND ETL_LOAD_DATE = 
(SELECT MAX(ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctcommondeposit_opndta') }}
  WHERE AS_OF_DATE = TO_DATE({{ SESSION_AS_OF_DATE() }}, 'MM/DD/YYYY') )
AND SOURCE_SYSTEM_NAME = 'FISERVOD'
),

sq_stg1_acctcommondeposit_opndta AS (
    SELECT
        ACCTCOMMONACCOUNT,
        MAJOR_TYPE,
        MAJOR_DESCRIPTION,
        INTMETHCD,
        INT_BASE,
        ACCT_CYCLE_CD,
        EARNINGS_CAL_PERIOD_CODE,
        ORIG_PERSON,
        ACCT_STMT_CYCLE_CD,
        ACCT_STMT_CYCLE_DESC,
        RETIREMENT_YN
    FROM stg1_acctcommondeposit_opndta
),

lkp_stg1_acctuserdefined_opndta_osof AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND
userfieldcd = 'OSOF'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_csof AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND
userfieldcd = 'CSOF'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_bsof AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND
userfieldcd = 'BSOF'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_opoa AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND
userfieldcd = 'OPOA'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_cpoa AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND
userfieldcd = 'CPOA'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_bpoa AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND
userfieldcd = 'BPOA'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_int_hist_info_opndta AS (
    SELECT
        ACCT_NBR,
        RATE_CHG_CAL_PER_CD
    FROM {{ source('brz', 'stg1_int_hist_info_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX(ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_int_hist_info_opndta') }}  WHERE AS_OF_DATE = TO_DATE({{ SESSION_AS_OF_DATE() }}, 'MM/DD/YYYY') )
AND SOURCE_SYSTEM_NAME = 'FISERVOD'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCT_NBR ORDER BY ACCT_NBR) = 1
),

lkp_stg1_acctuserdefined_opndta AS (
    SELECT
        ACCTNBR,
        USERFIELDVALUEDESC,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND
userfieldcd = 'ALTD'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_wasc AS (
    SELECT
        ACCTNBR,
        USERFIELDVALUEDESC,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND
userfieldcd = 'WASC'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_dadd AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND
userfieldcd = 'DADD'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_bdd AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND
userfieldcd = 'BDD'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_rdc AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND
userfieldcd = '6RDC'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

sq_joined AS (
    SELECT
        sq_stg1_acctcommondeposit_opndta.*,
        lkp_stg1_acctuserdefined_opndta_osof.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_OSOF__VALUE,
        lkp_stg1_acctuserdefined_opndta_csof.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_CSOF__VALUE,
        lkp_stg1_acctuserdefined_opndta_bsof.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_BSOF__VALUE,
        lkp_stg1_acctuserdefined_opndta_opoa.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_OPOA__VALUE,
        lkp_stg1_acctuserdefined_opndta_cpoa.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_CPOA__VALUE,
        lkp_stg1_acctuserdefined_opndta_bpoa.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_BPOA__VALUE,
        lkp_stg1_int_hist_info_opndta.RATE_CHG_CAL_PER_CD AS LKP_STG1_INT_HIST_INFO_OPNDTA__RATE_CHG_CAL_PER_CD,
        lkp_stg1_acctuserdefined_opndta.USERFIELDVALUEDESC AS LKP_STG1_ACCTUSERDEFINED_OPNDTA__USERFIELDVALUEDESC,
        lkp_stg1_acctuserdefined_opndta.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA__VALUE,
        lkp_stg1_acctuserdefined_opndta_wasc.USERFIELDVALUEDESC AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_WASC__USERFIELDVALUEDESC,
        lkp_stg1_acctuserdefined_opndta_wasc.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_WASC__VALUE,
        lkp_stg1_acctuserdefined_opndta_dadd.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_DADD__VALUE,
        lkp_stg1_acctuserdefined_opndta_bdd.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_BDD__VALUE,
        lkp_stg1_acctuserdefined_opndta_rdc.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_RDC__VALUE
    FROM sq_stg1_acctcommondeposit_opndta
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_osof ON lkp_stg1_acctuserdefined_opndta_osof.ACCTNBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_csof ON lkp_stg1_acctuserdefined_opndta_csof.ACCTNBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_bsof ON lkp_stg1_acctuserdefined_opndta_bsof.ACCTNBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_opoa ON lkp_stg1_acctuserdefined_opndta_opoa.ACCTNBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_cpoa ON lkp_stg1_acctuserdefined_opndta_cpoa.ACCTNBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_bpoa ON lkp_stg1_acctuserdefined_opndta_bpoa.ACCTNBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
    LEFT JOIN lkp_stg1_int_hist_info_opndta ON lkp_stg1_int_hist_info_opndta.ACCT_NBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta ON lkp_stg1_acctuserdefined_opndta.ACCTNBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_wasc ON lkp_stg1_acctuserdefined_opndta_wasc.ACCTNBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_dadd ON lkp_stg1_acctuserdefined_opndta_dadd.ACCTNBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_bdd ON lkp_stg1_acctuserdefined_opndta_bdd.ACCTNBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_rdc ON lkp_stg1_acctuserdefined_opndta_rdc.ACCTNBR = sq_stg1_acctcommondeposit_opndta.ACCTCOMMONACCOUNT
),

exp_format_coulmns AS (
    SELECT
        sq_joined.*,
        sq_joined.ACCTCOMMONACCOUNT AS ACCTCOMMONACCOUNT,
        TO_VARCHAR(sq_joined.ACCTCOMMONACCOUNT) AS O_ACCOUNT_NUMBER,
        sq_joined.MAJOR_DESCRIPTION AS MAJOR_DESCRIPTION,
        sq_joined.INTMETHCD AS INTMETHCD,
        sq_joined.INT_BASE AS INT_BASE,
        CASE WHEN (sq_joined.INTMETHCD = 'SMP') THEN ('SIMPLE-' || TO_VARCHAR(sq_joined.INT_BASE)) WHEN (sq_joined.INTMETHCD = 'CMP') THEN ('COMPOUND-' || TO_VARCHAR(sq_joined.INT_BASE)) WHEN (sq_joined.INTMETHCD IS NULL) THEN NULL ELSE NULL END AS O_INTEREST_CALC_METHOD_DESC,
        {{ SESSION_START_TIME() }} AS O_CREATE_DATE,
        'FISERVOD' AS O_SOURCE_SYSTEM_NAME,
        'CD   ' AS O_APPLSYSTM_CD,
        'NYCB' AS BANK_ABBR_NAME,
        sq_joined.ORIG_PERSON AS ORIG_PERSON,
        sq_joined.EARNINGS_CAL_PERIOD_CODE AS EARNINGS_CAL_PERIOD_CODE,
        sq_joined.ACCT_CYCLE_CD AS ACCT_CYCLE_CD,
        sq_joined.LKP_STG1_INT_HIST_INFO_OPNDTA__RATE_CHG_CAL_PER_CD AS RATE_CHG_CAL_PER_CD,
        sq_joined.MAJOR_TYPE AS MAJOR_TYPE,
        'NYCB' AS O_ORIGINAL_BANK_ABBR_NAME,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA__VALUE AS ALTERNATE_DEPOSIT_CODE,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA__USERFIELDVALUEDESC AS ALTERNATE_DEPOSIT_DESC,
        sq_joined.ACCT_STMT_CYCLE_CD AS ACCT_STATEMENT_CYCLE_CODE,
        sq_joined.ACCT_STMT_CYCLE_DESC AS ACCT_STATEMENT_CYCLE_DESC,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_RDC__VALUE AS REMOTE_DEPOSIT_CAPTURE_YN,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_BDD__VALUE AS I_VALUE,
        LTRIM(RTRIM(sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_BDD__VALUE)) AS O_BANKING_DEV_DISTRICT_YN_FLAG,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_DADD__VALUE AS DIGITAL_WALLET_ADDRESS,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_WASC__VALUE AS WAIVE_SERVICE_CHARGE_CD,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_WASC__USERFIELDVALUEDESC AS WAIVE_SERVICE_CHARGE_DESC,
        sq_joined.RETIREMENT_YN AS RETIREMENT_ACCOUNT_YN,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_BPOA__VALUE AS BUSINESS_ACCOUNT_PURPOSE,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_CPOA__VALUE AS CONSUMER_ACCOUNT_PURPOSE,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_OPOA__VALUE AS OTHER_ACCOUNT_PURPOSE,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_BSOF__VALUE AS BUSINESS_FUNDS_SOURCE,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_CSOF__VALUE AS CONSUMER_FUNDS_SOURCE,
        sq_joined.LKP_STG1_ACCTUSERDEFINED_OPNDTA_OSOF__VALUE AS OTHER_FUNDS_SOURCE
    FROM sq_joined
),

final AS (
    SELECT
        exp_format_coulmns.O_ACCOUNT_NUMBER AS ACCOUNT_NUMBER,
        exp_format_coulmns.MAJOR_DESCRIPTION AS ACCOUNT_TYPE_DESC,
        exp_format_coulmns.INTMETHCD AS INTEREST_CALC_METHOD_CODE,
        exp_format_coulmns.O_INTEREST_CALC_METHOD_DESC AS INTEREST_CALC_METHOD_DESC,
        exp_format_coulmns.O_CREATE_DATE AS CREATE_DATE,
        exp_format_coulmns.O_CREATE_DATE AS LAST_UPDATE_DATE,
        exp_format_coulmns.O_SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME,
        exp_format_coulmns.O_APPLSYSTM_CD AS APPLSYSTM_CD,
        exp_format_coulmns.BANK_ABBR_NAME AS BANK_ABBR_NAME,
        exp_format_coulmns.ORIG_PERSON AS AGENT_OFFICER_ID,
        exp_format_coulmns.EARNINGS_CAL_PERIOD_CODE AS PAYMENT_FREQUENCY_CODE,
        exp_format_coulmns.ACCT_CYCLE_CD AS RENEWAL_PMT_FREQUENCY_CODE,
        exp_format_coulmns.RATE_CHG_CAL_PER_CD AS RATE_CHANGE_FREQUENCY_CODE,
        exp_format_coulmns.MAJOR_TYPE AS ACCOUNT_TYPE_CODE,
        exp_format_coulmns.O_ORIGINAL_BANK_ABBR_NAME AS ORIGINAL_BANK_ABBR_NAME,
        exp_format_coulmns.ALTERNATE_DEPOSIT_CODE AS ALTERNATE_DEPOSIT_CODE,
        exp_format_coulmns.ALTERNATE_DEPOSIT_DESC AS ALTERNATE_DEPOSIT_DESC,
        exp_format_coulmns.ACCT_STATEMENT_CYCLE_CODE AS ACCT_STATEMENT_CYCLE_CODE,
        exp_format_coulmns.ACCT_STATEMENT_CYCLE_DESC AS ACCT_STATEMENT_CYCLE_DESC,
        exp_format_coulmns.REMOTE_DEPOSIT_CAPTURE_YN AS REMOTE_DEPOSIT_CAPTURE_YN,
        exp_format_coulmns.O_BANKING_DEV_DISTRICT_YN_FLAG AS BANKING_DEV_DISTRICT_YN_FLAG,
        exp_format_coulmns.DIGITAL_WALLET_ADDRESS AS DIGITAL_WALLET_ADDRESS,
        exp_format_coulmns.WAIVE_SERVICE_CHARGE_CD AS WAIVE_SERVICE_CHARGE_CD,
        exp_format_coulmns.WAIVE_SERVICE_CHARGE_DESC AS WAIVE_SERVICE_CHARGE_DESC,
        exp_format_coulmns.RETIREMENT_ACCOUNT_YN AS RETIREMENT_ACCOUNT_YN,
        exp_format_coulmns.BUSINESS_ACCOUNT_PURPOSE AS BUSINESS_ACCOUNT_PURPOSE,
        exp_format_coulmns.CONSUMER_ACCOUNT_PURPOSE AS CONSUMER_ACCOUNT_PURPOSE,
        exp_format_coulmns.OTHER_ACCOUNT_PURPOSE AS OTHER_ACCOUNT_PURPOSE,
        exp_format_coulmns.BUSINESS_FUNDS_SOURCE AS BUSINESS_FUNDS_SOURCE,
        exp_format_coulmns.CONSUMER_FUNDS_SOURCE AS CONSUMER_FUNDS_SOURCE,
        exp_format_coulmns.OTHER_FUNDS_SOURCE AS OTHER_FUNDS_SOURCE
    FROM exp_format_coulmns
)


SELECT * FROM final
