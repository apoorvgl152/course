-- Mapping: m_INSERT_STG2_DIM_SAFE_DEPOSIT_ACCOUNT
-- Target: STG2_DIM_SAFE_DEPOSIT_ACCOUNT
-- Source STG1_SDB_INFO_OPNDTA -> CTE stg1_sdb_info_opndta
-- Source Qualifier SQ_STG1_SDB_INFO_OPNDTA -> CTE sq_stg1_sdb_info_opndta
-- Lookup LKP_ACCTCOMMONDEPOSIT_AUTO_PAY_ACCOUNT_TYPE -> CTE lkp_acctcommondeposit_auto_pay_account_type
-- Lookup LKP_ACCTCOMMONDEPOSIT_AUTO_PAY_ACCOUNT_TYPE_DESC -> CTE lkp_acctcommondeposit_auto_pay_account_type_desc
-- Lookup LKP_ACCTSUBACCTALLOT_AUTO_PAY_ACCOUNT_NUMBER -> CTE lkp_acctsubacctallot_auto_pay_account_number
-- Lookup LKP_PRODUCT_INFO -> CTE lkp_product_info
-- Lookup join LKP_ACCTSUBACCTALLOT_AUTO_PAY_ACCOUNT_NUMBER LEFT JOIN in CTE sq_joined
-- Lookup join LKP_PRODUCT_INFO LEFT JOIN in CTE sq_joined
-- Expression EXP_FORMAT_OUTPUT -> CTE exp_format_output
-- Final target column order -> CTE final

{{
    config(
        materialized='table'
    )
}}

WITH
stg1_sdb_info_opndta AS (
    SELECT
        ETL_LOAD_DATE,
        AS_OF_DATE,
        CLIENT_NBR,
        PROD_DT,
        ACCOUNT_NBR,
        ACCOUNT_STATUS,
        MAJOR_TYPE,
        MINOR_TYPE,
        PERS_NBR,
        ORG_NBR,
        BRANCH,
        BRANCHNAME,
        NESTNBR,
        NEST_NAME,
        SECTION_NUMBER,
        SECTION_NAME,
        BOX_NBR,
        BOX_ID,
        BOX_STAT_NBR,
        BOX_STATUS,
        BOX_BRANCH,
        BOX_BRANCHNAME,
        BOX_TYPE_NBR,
        BOX_TYPE_DESC,
        BOX_ACTION_NBR,
        BOX_ACTION_DESC,
        EFFDATE,
        OWNER_NAME,
        INTERNALYN,
        ADDRESS_FORMAT,
        TERMDATETIME,
        ACCOUNT_DESC,
        BAL_AMT,
        BILLCALPERIODCD,
        CALPERIODDESC,
        BOX_NEXT_DUE_DATE,
        BOX_CLOSE_DATE,
        CLOSE_REASON_CD,
        BOX_CLOSE_DESC,
        BOX_ACTIVITY_NBR,
        BOX_ACTIVITY_PERS_NBR,
        BOX_ACTIVITY_DESC,
        BOX_ACTIVITY_DATE,
        TAX_BAL_AMT,
        KEY_REPLACE_CHRG_AMT,
        KEY_DEPOSIT_BAL_AMT,
        MISC_CHRG_AMT,
        DRILL_CHRG_AMT,
        LATE_CHRG_BAL_AMT,
        BOX_TYPE_ANNUAL_FEE_AMT,
        TAX_ORG_NBR,
        TAX_ORG_NAME,
        TAX_TYPE,
        TAX_PERCENT,
        TAX_FLAT_AMOUNT,
        TAX_EFFECTIVE_DATE,
        TAX_INACTIVE_DATE,
        DUE_DATE,
        PAST_DUE_DAYS,
        SOURCE_SYSTEM_NAME
    FROM {{ source('brz', 'stg1_sdb_info_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_sdb_info_opndta') }}) 
and
(PERS_NBR is not null or ORG_NBR is not null)
and
{{ source('brz', 'stg1_sdb_info_opndta') }}.ACCOUNT_STATUS not in ('APPR','ORIG')
),

sq_stg1_sdb_info_opndta AS (
    SELECT
        ETL_LOAD_DATE,
        AS_OF_DATE,
        CLIENT_NBR,
        PROD_DT,
        ACCOUNT_NBR,
        ACCOUNT_STATUS,
        MAJOR_TYPE,
        MINOR_TYPE,
        PERS_NBR,
        ORG_NBR,
        BRANCH,
        BRANCHNAME,
        NESTNBR,
        NEST_NAME,
        SECTION_NUMBER,
        SECTION_NAME,
        BOX_NBR,
        BOX_ID,
        BOX_STAT_NBR,
        BOX_STATUS,
        BOX_BRANCH,
        BOX_BRANCHNAME,
        BOX_TYPE_NBR,
        BOX_TYPE_DESC,
        BOX_ACTION_NBR,
        BOX_ACTION_DESC,
        EFFDATE,
        OWNER_NAME,
        INTERNALYN,
        ADDRESS_FORMAT,
        TERMDATETIME,
        ACCOUNT_DESC,
        BAL_AMT,
        BILLCALPERIODCD,
        CALPERIODDESC,
        BOX_NEXT_DUE_DATE,
        BOX_CLOSE_DATE,
        CLOSE_REASON_CD,
        BOX_CLOSE_DESC,
        BOX_ACTIVITY_NBR,
        BOX_ACTIVITY_PERS_NBR,
        BOX_ACTIVITY_DESC,
        BOX_ACTIVITY_DATE,
        TAX_BAL_AMT,
        KEY_REPLACE_CHRG_AMT,
        KEY_DEPOSIT_BAL_AMT,
        MISC_CHRG_AMT,
        DRILL_CHRG_AMT,
        LATE_CHRG_BAL_AMT,
        BOX_TYPE_ANNUAL_FEE_AMT,
        TAX_ORG_NBR,
        TAX_ORG_NAME,
        TAX_TYPE,
        TAX_PERCENT,
        TAX_FLAT_AMOUNT,
        TAX_EFFECTIVE_DATE,
        TAX_INACTIVE_DATE,
        DUE_DATE,
        PAST_DUE_DAYS,
        SOURCE_SYSTEM_NAME
    FROM stg1_sdb_info_opndta
),

lkp_acctcommondeposit_auto_pay_account_type AS (
    SELECT
        ACCTCOMMONACCOUNT,
        MAJOR_TYPE
    FROM {{ source('brz', 'stg1_acctcommondeposit_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctcommondeposit_opndta') }})
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTCOMMONACCOUNT ORDER BY ACCTCOMMONACCOUNT) = 1
),

lkp_acctcommondeposit_auto_pay_account_type_desc AS (
    SELECT
        ACCTCOMMONACCOUNT,
        MAJOR_DESCRIPTION
    FROM {{ source('brz', 'stg1_acctcommondeposit_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctcommondeposit_opndta') }})
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTCOMMONACCOUNT ORDER BY ACCTCOMMONACCOUNT) = 1
),

lkp_acctsubacctallot_auto_pay_account_number AS (
    SELECT
        RECVINTERNLACCTNBR,
        ACCTNBR
    FROM {{ source('brz', 'stg1_acctsubacctallot_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctsubacctallot_opndta') }})
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY RECVINTERNLACCTNBR ORDER BY RECVINTERNLACCTNBR) = 1
),

lkp_product_info AS (
    SELECT
        MAJOR_TYPE,
        MAJOR_DESCRIPTION
    FROM {{ source('brz', 'stg1_mjmi_product_info_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_mjmi_product_info_opndta') }})
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY MAJOR_TYPE ORDER BY MAJOR_TYPE) = 1
),

sq_joined AS (
    SELECT
        sq_stg1_sdb_info_opndta.*,
        lkp_acctsubacctallot_auto_pay_account_number.ACCTNBR AS LKP_ACCTSUBACCTALLOT_AUTO_PAY_ACCOUNT_NUMBER__ACCTNBR,
        lkp_product_info.MAJOR_DESCRIPTION AS LKP_PRODUCT_INFO__MAJOR_DESCRIPTION
    FROM sq_stg1_sdb_info_opndta
    LEFT JOIN lkp_acctsubacctallot_auto_pay_account_number ON lkp_acctsubacctallot_auto_pay_account_number.RECVINTERNLACCTNBR = sq_stg1_sdb_info_opndta.ACCOUNT_NBR
    LEFT JOIN lkp_product_info ON lkp_product_info.MAJOR_TYPE = sq_stg1_sdb_info_opndta.MAJOR_TYPE
),

exp_format_output AS (
    SELECT
        sq_joined.*,
        sq_joined.BRANCHNAME AS I_BRANCHNAME,
        sq_joined.BOX_NEXT_DUE_DATE AS I_BOX_NEXT_DUE_DATE,
        sq_joined.PERS_NBR AS I_PERS_NBR,
        sq_joined.ORG_NBR AS I_ORG_NBR,
        sq_joined.ACCOUNT_NBR AS I_ACCOUNT_NBR,
        sq_joined.LKP_ACCTSUBACCTALLOT_AUTO_PAY_ACCOUNT_NUMBER__ACCTNBR AS I_AUTO_PAY_ACCOUNT_NUMBER,
        TO_VARCHAR(sq_joined.ACCOUNT_NBR) AS ACCOUNT_NBR,
        TO_NUMBER(SUBSTR(sq_joined.BRANCHNAME, 0, 4)) AS BRANCH_NUMBER,
        sq_joined.BOX_NBR AS BOX_NBR,
        TO_VARCHAR(CASE WHEN (sq_joined.PERS_NBR IS NULL) THEN sq_joined.ORG_NBR ELSE sq_joined.PERS_NBR END) AS CIF_KEY,
        DATEADD(YEAR, -(1), sq_joined.BOX_NEXT_DUE_DATE) AS LAST_BILL_DATE,
        TO_VARCHAR(sq_joined.LKP_ACCTSUBACCTALLOT_AUTO_PAY_ACCOUNT_NUMBER__ACCTNBR) AS AUTO_PAY_ACCOUNT_NUMBER,
        {{ SESSION_START_TIME() }} AS CREATE_DATE,
        {{ SESSION_START_TIME() }} AS LAST_UPDATE_DATE,
        'FISERVOD' AS SOURCE_SYSTEM_NAME,
        'SDB  ' AS APPLSYSTM_CD,
        'NYCB' AS BANK_ABBR_NAME,
        sq_joined.MAJOR_TYPE AS ACCOUNT_TYPE_CODE,
        'NYCB' AS ORIGINAL_BANK_ABBR_NAME
    FROM sq_joined
),

lkp_joined AS (
    SELECT
        exp_format_output.*,
        lkp_acctcommondeposit_auto_pay_account_type.MAJOR_TYPE AS LKP_ACCTCOMMONDEPOSIT_AUTO_PAY_ACCOUNT_TYPE__MAJOR_TYPE,
        lkp_acctcommondeposit_auto_pay_account_type_desc.MAJOR_DESCRIPTION AS LKP_ACCTCOMMONDEPOSIT_AUTO_PAY_ACCOUNT_TYPE_DESC__MAJOR_DESCRIPTION
    FROM exp_format_output
    LEFT JOIN lkp_acctcommondeposit_auto_pay_account_type ON lkp_acctcommondeposit_auto_pay_account_type.ACCTCOMMONACCOUNT = exp_format_output.LKP_ACCTSUBACCTALLOT_AUTO_PAY_ACCOUNT_NUMBER__ACCTNBR
    LEFT JOIN lkp_acctcommondeposit_auto_pay_account_type_desc ON lkp_acctcommondeposit_auto_pay_account_type_desc.ACCTCOMMONACCOUNT = exp_format_output.LKP_ACCTSUBACCTALLOT_AUTO_PAY_ACCOUNT_NUMBER__ACCTNBR
),

final AS (
    SELECT
        lkp_joined.ACCOUNT_NBR AS ACCOUNT_NUMBER,
        lkp_joined.BRANCH_NUMBER AS BRANCH_NUMBER,
        lkp_joined.BOX_NBR AS BOX_NUMBER,
        lkp_joined.CIF_KEY AS CIF_KEY,
        lkp_joined.LKP_PRODUCT_INFO__MAJOR_DESCRIPTION AS ACCOUNT_TYPE_DESC,
        lkp_joined.LAST_BILL_DATE AS LAST_BILL_DATE,
        lkp_joined.LKP_ACCTCOMMONDEPOSIT_AUTO_PAY_ACCOUNT_TYPE__MAJOR_TYPE AS AUTO_PAY_ACCOUNT_TYPE,
        lkp_joined.AUTO_PAY_ACCOUNT_NUMBER AS AUTO_PAY_ACCOUNT_NUMBER,
        lkp_joined.LKP_ACCTCOMMONDEPOSIT_AUTO_PAY_ACCOUNT_TYPE_DESC__MAJOR_DESCRIPTION AS AUTO_PAY_ACCOUNT_TYPE_DESC,
        lkp_joined.CREATE_DATE AS CREATE_DATE,
        lkp_joined.LAST_UPDATE_DATE AS LAST_UPDATE_DATE,
        lkp_joined.SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME,
        lkp_joined.APPLSYSTM_CD AS APPLSYSTM_CD,
        lkp_joined.BANK_ABBR_NAME AS BANK_ABBR_NAME,
        lkp_joined.ACCOUNT_TYPE_CODE AS ACCOUNT_TYPE_CODE,
        lkp_joined.ORIGINAL_BANK_ABBR_NAME AS ORIGINAL_BANK_ABBR_NAME
    FROM lkp_joined
)


SELECT * FROM final
