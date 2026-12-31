-- Workflow: wf_DIM_ACCT_CUST_ROLE_XREF
-- Target: STG2_DIM_ACCT_CUST_ROLE_XREF
--
-- Informatica session order after the tax-flag updates:
--   1. PERS      truncates Stage 2, then inserts
--   2. ORG       appends
--   3. LOANS     appends
--   4. DEPOSITS  appends
--   5. ACCTCOMMON appends
-- This model rebuilds that Stage 2 table as one union.
-- Unmapped target columns are selected as NULL.

{{ config(materialized='table') }}

WITH
-- Shared lookups used by more than one Stage 2 mapping.
lkp_dim_customer_pers AS (
    SELECT CUSTOMER_NUMBER, DIM_CUSTOMER_ID
    FROM {{ source('dimdw', 'dim_customer') }}
    WHERE SOURCE_SYSTEM_NAME = 'FISERVOD'
      AND BUSINESS_CUSTOMER_YN_FLAG = 'N'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY CUSTOMER_NUMBER ORDER BY CUSTOMER_NUMBER) = 1
),

lkp_dim_customer_org AS (
    SELECT CUSTOMER_NUMBER, DIM_CUSTOMER_ID
    FROM {{ source('dimdw', 'dim_customer') }}
    WHERE SOURCE_SYSTEM_NAME = 'FISERVOD'
      AND BUSINESS_CUSTOMER_YN_FLAG = 'Y'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY CUSTOMER_NUMBER ORDER BY CUSTOMER_NUMBER) = 1
),

lkp_dim_account_fiserv AS (
    SELECT ACCOUNT_NUMBER, DIM_ACCOUNT_ID
    FROM {{ ref('dim_account') }}
    WHERE SOURCE_SYSTEM_NAME = 'FISERVOD'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCOUNT_NUMBER ORDER BY ACCOUNT_NUMBER) = 1
),

lkp_relationship_by_code AS (
    SELECT RELATIONSHIP_CODE, RELATIONSHIP_DESCRIPTION
    FROM {{ source('dimdw', 'dim_customer_relationship') }}
    WHERE source_system_name = 'FISERVOD'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY RELATIONSHIP_CODE ORDER BY RELATIONSHIP_CODE) = 1
),

lkp_relationship_by_desc AS (
    SELECT RELATIONSHIP_DESCRIPTION, RELATIONSHIP_CODE
    FROM {{ source('dimdw', 'dim_customer_relationship') }}
    WHERE source_system_name = 'DW ASSIGNED'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY RELATIONSHIP_DESCRIPTION ORDER BY RELATIONSHIP_DESCRIPTION) = 1
),

lkp_extintf_role AS (
    SELECT FROMVALUE, TOVALUE
    FROM {{ source('brz', 'stg1_extintfvarfromto_opndta') }}
    WHERE ETL_LOAD_DATE = (
        SELECT MAX(ETL_LOAD_DATE)
        FROM {{ source('brz', 'stg1_extintfvarfromto_opndta') }}
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY FROMVALUE ORDER BY FROMVALUE) = 1
),

lkp_extintf_6rrc AS (
    SELECT FROMVALUE, TOVALUE
    FROM {{ source('brz', 'stg1_extintfvarfromto_opndta') }}
    WHERE ETL_LOAD_DATE = (
        SELECT MAX(ETL_LOAD_DATE)
        FROM {{ source('brz', 'stg1_extintfvarfromto_opndta') }}
    )
      AND EXTINTFVARCD = '6RRC'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY FROMVALUE ORDER BY FROMVALUE) = 1
),

lkp_role_pers_latest AS (
    SELECT PERSNBR, ACCTNBR, ORGNBR, ACCTROLECD, EFFDATE, INACTIVEDATE
    FROM {{ ref('stg1_acctacctrolepers_opndta') }}
    WHERE ETL_LOAD_DATE = (
        SELECT MAX(ETL_LOAD_DATE)
        FROM {{ ref('stg1_acctacctrolepers_opndta') }}
    )
),

lkp_role_org_latest AS (
    SELECT ORGNBR, ACCTNBR, ACCTROLECD, EFFDATE, INACTIVEDATE
    FROM {{ ref('stg1_acctacctroleorg_opndta') }}
    WHERE ETL_LOAD_DATE = (
        SELECT MAX(ETL_LOAD_DATE)
        FROM {{ ref('stg1_acctacctroleorg_opndta') }}
    )
),

-- Mapping: m_INSERT_STG2_DIM_ACCT_CUST_ROLE_XREF_PERS
-- Source filter: latest STG1_ACCTACCTROLEPERS_OPNDTA load.
-- ACCOUNT_TAX_REPORTED_YN is set to 'N'.
pers_rows AS (
    SELECT
        lkp_dim_account_fiserv.DIM_ACCOUNT_ID,
        lkp_dim_customer_pers.DIM_CUSTOMER_ID,
        sq.ACCTROLECD AS ACCOUNT_ROLE_CODE,
        lkp_relationship_by_code.RELATIONSHIP_DESCRIPTION AS ACCOUNT_ROLE_DESC,
        sq.EFFDATE AS ROLE_EFFECTIVE_DATE,
        sq.INACTIVEDATE AS ROLE_INACTIVE_DATE,
        {{ SESSION_START_TIME() }} AS CREATE_DATE,
        {{ SESSION_START_TIME() }} AS LAST_UPDATE_DATE,
        'FISERVOD' AS SOURCE_SYSTEM_NAME,
        'N' AS ACCOUNT_TAX_REPORTED_YN,
        lkp_extintf_role.TOVALUE AS FCRM_EXTERNAL_ROLE_CODE
    FROM {{ ref('stg1_acctacctrolepers_opndta') }} sq
    LEFT JOIN lkp_dim_customer_pers
        ON lkp_dim_customer_pers.CUSTOMER_NUMBER = TO_VARCHAR(sq.PERSNBR)
    LEFT JOIN lkp_dim_account_fiserv
        ON lkp_dim_account_fiserv.ACCOUNT_NUMBER = TO_VARCHAR(sq.ACCTNBR)
    LEFT JOIN lkp_relationship_by_code
        ON lkp_relationship_by_code.RELATIONSHIP_CODE = sq.ACCTROLECD
    LEFT JOIN lkp_extintf_role
        ON lkp_extintf_role.FROMVALUE = sq.ACCTROLECD
    WHERE sq.ETL_LOAD_DATE = (
        SELECT MAX(ETL_LOAD_DATE)
        FROM {{ ref('stg1_acctacctrolepers_opndta') }}
    )
),

-- Mapping: m_INSERT_STG2_DIM_ACCT_CUST_ROLE_XREF_ORG
-- Source filter: latest STG1_ACCTACCTROLEORG_OPNDTA load.
-- Customer lookup uses business flag Y.
org_rows AS (
    SELECT
        lkp_dim_account_fiserv.DIM_ACCOUNT_ID,
        lkp_dim_customer_org.DIM_CUSTOMER_ID,
        sq.ACCTROLECD AS ACCOUNT_ROLE_CODE,
        lkp_relationship_by_code.RELATIONSHIP_DESCRIPTION AS ACCOUNT_ROLE_DESC,
        sq.EFFDATE AS ROLE_EFFECTIVE_DATE,
        sq.INACTIVEDATE AS ROLE_INACTIVE_DATE,
        {{ SESSION_START_TIME() }} AS CREATE_DATE,
        {{ SESSION_START_TIME() }} AS LAST_UPDATE_DATE,
        'FISERVOD' AS SOURCE_SYSTEM_NAME,
        'N' AS ACCOUNT_TAX_REPORTED_YN,
        lkp_extintf_role.TOVALUE AS FCRM_EXTERNAL_ROLE_CODE
    FROM {{ ref('stg1_acctacctroleorg_opndta') }} sq
    LEFT JOIN lkp_dim_customer_org
        ON lkp_dim_customer_org.CUSTOMER_NUMBER = TO_VARCHAR(sq.ORGNBR)
    LEFT JOIN lkp_dim_account_fiserv
        ON lkp_dim_account_fiserv.ACCOUNT_NUMBER = TO_VARCHAR(sq.ACCTNBR)
    LEFT JOIN lkp_relationship_by_code
        ON lkp_relationship_by_code.RELATIONSHIP_CODE = sq.ACCTROLECD
    LEFT JOIN lkp_extintf_role
        ON lkp_extintf_role.FROMVALUE = sq.ACCTROLECD
    WHERE sq.ETL_LOAD_DATE = (
        SELECT MAX(ETL_LOAD_DATE)
        FROM {{ ref('stg1_acctacctroleorg_opndta') }}
    )
),

-- Mapping: m_INSERT_STG2_DIM_ACCT_CUST_ROLE_XREF_LOANS
-- Source filter: MAJOR_TYPE IN ('CML','CNS','MTG') and latest load.
-- Role dates and FCRM_EXTERNAL_ROLE_CODE are not mapped.
loan_account AS (
    SELECT ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE, DIM_ACCOUNT_ID
    FROM {{ ref('dim_account') }}
    WHERE ACCOUNT_TYPE_CODE IN ('CML', 'CNS', 'MTG')
      AND SOURCE_SYSTEM_NAME = 'FISERVOD'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE
        ORDER BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE
    ) = 1
),

loan_rows AS (
    SELECT
        loan_account.DIM_ACCOUNT_ID,
        IFF(sq.PERSNBR IS NOT NULL, pers.DIM_CUSTOMER_ID, org.DIM_CUSTOMER_ID) AS DIM_CUSTOMER_ID,
        lkp_relationship_by_desc.RELATIONSHIP_CODE AS ACCOUNT_ROLE_CODE,
        sq.OWNDESC AS ACCOUNT_ROLE_DESC,
        CAST(NULL AS TIMESTAMP) AS ROLE_EFFECTIVE_DATE,
        CAST(NULL AS TIMESTAMP) AS ROLE_INACTIVE_DATE,
        {{ SESSION_START_TIME() }} AS CREATE_DATE,
        {{ SESSION_START_TIME() }} AS LAST_UPDATE_DATE,
        'FISERVOD' AS SOURCE_SYSTEM_NAME,
        'Y' AS ACCOUNT_TAX_REPORTED_YN,
        CAST(NULL AS VARCHAR) AS FCRM_EXTERNAL_ROLE_CODE
    FROM {{ ref('stg1_acctcommonloan_opndta') }} sq
    LEFT JOIN lkp_dim_customer_pers pers
        ON pers.CUSTOMER_NUMBER = TO_VARCHAR(sq.PERSNBR)
    LEFT JOIN lkp_dim_customer_org org
        ON org.CUSTOMER_NUMBER = TO_VARCHAR(sq.ORG_NBR)
    LEFT JOIN loan_account
        ON loan_account.ACCOUNT_NUMBER = TO_VARCHAR(sq.ACCOUNT)
       AND loan_account.ACCOUNT_TYPE_CODE = sq.MAJOR_TYPE
    LEFT JOIN lkp_relationship_by_desc
        ON lkp_relationship_by_desc.RELATIONSHIP_DESCRIPTION = sq.OWNDESC
    WHERE sq.MAJOR_TYPE IN ('CML', 'CNS', 'MTG')
      AND sq.ETL_LOAD_DATE = (
          SELECT MAX(ETL_LOAD_DATE)
          FROM {{ ref('stg1_acctcommonloan_opndta') }}
      )
),

-- Mapping: m_INSERT_STG2_DIM_ACCT_CUST_ROLE_XREF_DEPOSITS
-- Source filter: MAJOR_TYPE IN ('CK','SAV','TD','LEAS') and latest load.
-- Role code comes from the unconnected role lookup, then FCRM code 6RRC.
-- Role dates are not mapped.
deposit_account AS (
    SELECT ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE, DIM_ACCOUNT_ID
    FROM {{ ref('dim_account') }}
    WHERE ACCOUNT_TYPE_CODE IN ('CK', 'SAV', 'TD', 'LEAS')
      AND SOURCE_SYSTEM_NAME = 'FISERVOD'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE
        ORDER BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE
    ) = 1
),

deposit_role_pers AS (
    SELECT PERSNBR, ACCTROLECD
    FROM lkp_role_pers_latest
    -- VERIFY MULTIPLE-MATCH POLICY
    -- Lookup condition is PERSNBR = I_PERSNBR. The call also passes the account number.
    QUALIFY ROW_NUMBER() OVER (PARTITION BY PERSNBR ORDER BY PERSNBR) = 1
),

deposit_role_org AS (
    SELECT ACCTNBR, ORGNBR, ACCTROLECD
    FROM lkp_role_org_latest
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR, ORGNBR ORDER BY ACCTNBR, ORGNBR) = 1
),

deposit_rows AS (
    SELECT
        deposit_account.DIM_ACCOUNT_ID,
        IFF(sq.PERSNBR IS NOT NULL, pers.DIM_CUSTOMER_ID, org.DIM_CUSTOMER_ID) AS DIM_CUSTOMER_ID,
        lkp_relationship_by_desc.RELATIONSHIP_CODE AS ACCOUNT_ROLE_CODE,
        sq.OWNDESC AS ACCOUNT_ROLE_DESC,
        CAST(NULL AS TIMESTAMP) AS ROLE_EFFECTIVE_DATE,
        CAST(NULL AS TIMESTAMP) AS ROLE_INACTIVE_DATE,
        {{ SESSION_START_TIME() }} AS CREATE_DATE,
        {{ SESSION_START_TIME() }} AS LAST_UPDATE_DATE,
        'FISERVOD' AS SOURCE_SYSTEM_NAME,
        'Y' AS ACCOUNT_TAX_REPORTED_YN,
        lkp_extintf_6rrc.TOVALUE AS FCRM_EXTERNAL_ROLE_CODE
    FROM {{ ref('stg1_acctcommondeposit_opndta') }} sq
    LEFT JOIN lkp_dim_customer_pers pers
        ON pers.CUSTOMER_NUMBER = TO_VARCHAR(sq.PERSNBR)
    LEFT JOIN lkp_dim_customer_org org
        ON org.CUSTOMER_NUMBER = TO_VARCHAR(sq.ORG_NBR)
    LEFT JOIN deposit_account
        ON deposit_account.ACCOUNT_NUMBER = TO_VARCHAR(sq.ACCTCOMMONACCOUNT)
       AND deposit_account.ACCOUNT_TYPE_CODE = sq.MAJOR_TYPE
    LEFT JOIN lkp_relationship_by_desc
        ON lkp_relationship_by_desc.RELATIONSHIP_DESCRIPTION = sq.OWNDESC
    LEFT JOIN deposit_role_pers
        ON deposit_role_pers.PERSNBR = sq.PERSNBR
    LEFT JOIN deposit_role_org
        ON deposit_role_org.ACCTNBR = sq.ACCTCOMMONACCOUNT
       AND deposit_role_org.ORGNBR = sq.ORG_NBR
    LEFT JOIN lkp_extintf_6rrc
        ON lkp_extintf_6rrc.FROMVALUE = IFF(
            sq.PERSNBR IS NOT NULL,
            deposit_role_pers.ACCTROLECD,
            IFF(sq.ORG_NBR IS NOT NULL, deposit_role_org.ACCTROLECD, NULL)
        )
    WHERE sq.MAJOR_TYPE IN ('CK', 'SAV', 'TD', 'LEAS')
      AND sq.ETL_LOAD_DATE = (
          SELECT MAX(ETL_LOAD_DATE)
          FROM {{ ref('stg1_acctcommondeposit_opndta') }}
      )
),

-- Mapping: m_INSERT_STG2_DIM_ACCT_CUST_ROLE_XREF_ACCTCOMMON
-- Source filter: MAJOR_TYPE IN ('GL','RR','RTMT') and latest load.
-- Role code, description, and dates come from the person or organization role lookup.
common_account AS (
    SELECT ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE, DIM_ACCOUNT_ID
    FROM {{ ref('dim_account') }}
    WHERE ACCOUNT_TYPE_CODE IN ('GL', 'RR', 'RTMT')
      AND SOURCE_SYSTEM_NAME = 'FISERVOD'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE
        ORDER BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE
    ) = 1
),

common_role_pers AS (
    SELECT PERSNBR, ACCTROLECD, EFFDATE, INACTIVEDATE
    FROM lkp_role_pers_latest
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY PERSNBR ORDER BY PERSNBR) = 1
),

common_role_org AS (
    SELECT ORGNBR, ACCTROLECD, EFFDATE, INACTIVEDATE
    FROM lkp_role_org_latest
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ORGNBR ORDER BY ORGNBR) = 1
),

common_rows AS (
    SELECT
        common_account.DIM_ACCOUNT_ID,
        IFF(sq.PERSNBR IS NOT NULL, pers.DIM_CUSTOMER_ID, org.DIM_CUSTOMER_ID) AS DIM_CUSTOMER_ID,
        IFF(sq.PERSNBR IS NOT NULL, common_role_pers.ACCTROLECD, common_role_org.ACCTROLECD) AS ACCOUNT_ROLE_CODE,
        lkp_relationship_by_code.RELATIONSHIP_DESCRIPTION AS ACCOUNT_ROLE_DESC,
        IFF(sq.PERSNBR IS NOT NULL, common_role_pers.EFFDATE, common_role_org.EFFDATE) AS ROLE_EFFECTIVE_DATE,
        IFF(sq.PERSNBR IS NOT NULL, common_role_pers.INACTIVEDATE, common_role_org.INACTIVEDATE) AS ROLE_INACTIVE_DATE,
        {{ SESSION_START_TIME() }} AS CREATE_DATE,
        {{ SESSION_START_TIME() }} AS LAST_UPDATE_DATE,
        'FISERVOD' AS SOURCE_SYSTEM_NAME,
        'Y' AS ACCOUNT_TAX_REPORTED_YN,
        lkp_extintf_6rrc.TOVALUE AS FCRM_EXTERNAL_ROLE_CODE
    FROM {{ ref('stg1_acctcommon_opndta') }} sq
    LEFT JOIN lkp_dim_customer_pers pers
        ON pers.CUSTOMER_NUMBER = TO_VARCHAR(sq.PERSNBR)
    LEFT JOIN lkp_dim_customer_org org
        ON org.CUSTOMER_NUMBER = TO_VARCHAR(sq.ORG_NBR)
    LEFT JOIN common_account
        ON common_account.ACCOUNT_NUMBER = TO_VARCHAR(sq.ACCOUNT)
       AND common_account.ACCOUNT_TYPE_CODE = sq.MAJOR_TYPE
    LEFT JOIN common_role_pers
        ON common_role_pers.PERSNBR = sq.PERSNBR
    LEFT JOIN common_role_org
        ON common_role_org.ORGNBR = sq.ORG_NBR
    LEFT JOIN lkp_relationship_by_code
        ON lkp_relationship_by_code.RELATIONSHIP_CODE = IFF(
            sq.PERSNBR IS NOT NULL,
            common_role_pers.ACCTROLECD,
            common_role_org.ACCTROLECD
        )
    LEFT JOIN lkp_extintf_6rrc
        ON lkp_extintf_6rrc.FROMVALUE = IFF(
            sq.PERSNBR IS NOT NULL,
            common_role_pers.ACCTROLECD,
            common_role_org.ACCTROLECD
        )
    WHERE sq.MAJOR_TYPE IN ('GL', 'RR', 'RTMT')
      AND sq.ETL_LOAD_DATE = (
          SELECT MAX(ETL_LOAD_DATE)
          FROM {{ ref('stg1_acctcommon_opndta') }}
      )
)

SELECT * FROM pers_rows
UNION ALL
SELECT * FROM org_rows
UNION ALL
SELECT * FROM loan_rows
UNION ALL
SELECT * FROM deposit_rows
UNION ALL
SELECT * FROM common_rows
