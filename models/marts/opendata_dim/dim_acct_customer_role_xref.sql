-- DIM table: DIM_ACCT_CUSTOMER_ROLE_XREF
-- Workflow: wf_DIM_ACCT_CUST_ROLE_XREF
-- Target: DIM_ACCT_CUSTOMER_ROLE_XREF
-- Keys: DIM_ACCOUNT_ID, DIM_CUSTOMER_ID, ACCOUNT_ROLE_CODE
--
-- Session order:
--   1. m_UPDATE_DIM_ACCT_CUSTOMER_ROLE_XREF_PERS sets ACCOUNT_TAX_REPORTED_YN
--   2. m_UPDATE_DIM_ACCT_CUSTOMER_ROLE_XREF_ORG sets ACCOUNT_TAX_REPORTED_YN
--   3. Stage 2 is rebuilt by stg2_dim_acct_cust_role_xref
--   4. m_INS_UPD_DIM_ACCT_CUSTOMER_ROLE_XREF inserts or updates the dimension
--
-- Insert writes every target column.
-- Update writes ACCOUNT_ROLE_DESC, ROLE_EFFECTIVE_DATE, ROLE_INACTIVE_DATE,
-- LAST_UPDATE_DATE, ACCOUNT_TAX_REPORTED_YN, and FCRM_EXTERNAL_ROLE_CODE.

{{ config(
    materialized='incremental' if (var('scd_type', 1) | int) == 1 else 'table',
    incremental_strategy='merge',
    unique_key=['DIM_ACCOUNT_ID', 'DIM_CUSTOMER_ID', 'ACCOUNT_ROLE_CODE'],
    on_schema_change='append_new_columns'
) }}

WITH
prior_rows AS (
    {% if dim_prior_relation_exists() %}
    SELECT
        DIM_ACCOUNT_ID,
        DIM_CUSTOMER_ID,
        ACCOUNT_ROLE_CODE,
        ACCOUNT_ROLE_DESC,
        ROLE_EFFECTIVE_DATE,
        ROLE_INACTIVE_DATE,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME,
        ACCOUNT_TAX_REPORTED_YN,
        FCRM_EXTERNAL_ROLE_CODE
    FROM {{ this }}
    {% if (var('scd_type', 1) | int) == 2 %}
    WHERE {{ session_as_of_date(active=true) }}
    {% endif %}
    {% else %}
    SELECT
        CAST(NULL AS NUMBER) AS DIM_ACCOUNT_ID,
        CAST(NULL AS NUMBER) AS DIM_CUSTOMER_ID,
        CAST(NULL AS VARCHAR) AS ACCOUNT_ROLE_CODE,
        CAST(NULL AS VARCHAR) AS ACCOUNT_ROLE_DESC,
        CAST(NULL AS TIMESTAMP) AS ROLE_EFFECTIVE_DATE,
        CAST(NULL AS TIMESTAMP) AS ROLE_INACTIVE_DATE,
        CAST(NULL AS TIMESTAMP) AS CREATE_DATE,
        CAST(NULL AS TIMESTAMP) AS LAST_UPDATE_DATE,
        CAST(NULL AS VARCHAR) AS SOURCE_SYSTEM_NAME,
        CAST(NULL AS VARCHAR) AS ACCOUNT_TAX_REPORTED_YN,
        CAST(NULL AS VARCHAR) AS FCRM_EXTERNAL_ROLE_CODE
    WHERE 1 = 0
    {% endif %}
),

lkp_tax_account AS (
    SELECT ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE, DIM_ACCOUNT_ID
    FROM {{ ref('dim_account') }}
    WHERE SOURCE_SYSTEM_NAME = 'FISERVOD'
      AND ACCOUNT_TYPE_CODE IN ('CML', 'CNS', 'MTG', 'CK', 'SAV', 'TD', 'LEAS')
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE
        ORDER BY ACCOUNT_NUMBER, ACCOUNT_TYPE_CODE
    ) = 1
),

lkp_tax_customer_pers AS (
    SELECT CUSTOMER_NUMBER, DIM_CUSTOMER_ID
    FROM {{ source('dimdw', 'dim_customer') }}
    WHERE SOURCE_SYSTEM_NAME = 'FISERVOD'
      AND BUSINESS_CUSTOMER_YN_FLAG = 'N'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY CUSTOMER_NUMBER ORDER BY CUSTOMER_NUMBER) = 1
),

lkp_tax_customer_org AS (
    SELECT CUSTOMER_NUMBER, DIM_CUSTOMER_ID
    FROM {{ source('dimdw', 'dim_customer') }}
    WHERE SOURCE_SYSTEM_NAME = 'FISERVOD'
      AND BUSINESS_CUSTOMER_YN_FLAG = 'Y'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY CUSTOMER_NUMBER ORDER BY CUSTOMER_NUMBER) = 1
),

-- Session 1: person tax-owner update.
-- Use All Values returns every xref row for the looked-up DIM_ACCOUNT_ID.
-- The update key is that xref row's DIM_ACCOUNT_ID and DIM_CUSTOMER_ID.
-- A missed customer lookup still updates those xref rows. The flag comparison is then not equal, so the flag is N.
tax_pers_updates AS (
    SELECT
        prior_rows.DIM_ACCOUNT_ID,
        prior_rows.DIM_CUSTOMER_ID,
        {{ SESSION_START_TIME() }} AS LAST_UPDATE_DATE,
        IFF(
            prior_rows.DIM_ACCOUNT_ID = lkp_tax_account.DIM_ACCOUNT_ID,
            IFF(lkp_tax_customer_pers.DIM_CUSTOMER_ID = prior_rows.DIM_CUSTOMER_ID, 'Y', 'N'),
            NULL
        ) AS ACCOUNT_TAX_REPORTED_YN
    FROM {{ ref('stg1_acctcommon_opndta') }} sq
    INNER JOIN lkp_tax_account
        ON lkp_tax_account.ACCOUNT_NUMBER = TO_VARCHAR(sq.ACCOUNT)
       AND lkp_tax_account.ACCOUNT_TYPE_CODE = sq.MAJOR_TYPE
    LEFT JOIN lkp_tax_customer_pers
        ON lkp_tax_customer_pers.CUSTOMER_NUMBER = TO_VARCHAR(sq.PERSNBR)
    INNER JOIN prior_rows
        ON prior_rows.DIM_ACCOUNT_ID = lkp_tax_account.DIM_ACCOUNT_ID
    WHERE sq.MAJOR_TYPE IN ('CML', 'CNS', 'MTG', 'CK', 'SAV', 'TD', 'LEAS')
      AND sq.PERSNBR IS NOT NULL
      AND sq.ETL_LOAD_DATE = (
          SELECT MAX(ETL_LOAD_DATE)
          FROM {{ ref('stg1_acctcommon_opndta') }}
      )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY prior_rows.DIM_ACCOUNT_ID, prior_rows.DIM_CUSTOMER_ID
        ORDER BY prior_rows.DIM_ACCOUNT_ID, prior_rows.DIM_CUSTOMER_ID
    ) = 1
),

after_pers AS (
    SELECT
        prior_rows.DIM_ACCOUNT_ID,
        prior_rows.DIM_CUSTOMER_ID,
        prior_rows.ACCOUNT_ROLE_CODE,
        prior_rows.ACCOUNT_ROLE_DESC,
        prior_rows.ROLE_EFFECTIVE_DATE,
        prior_rows.ROLE_INACTIVE_DATE,
        prior_rows.CREATE_DATE,
        IFF(tax_pers_updates.DIM_ACCOUNT_ID IS NOT NULL, tax_pers_updates.LAST_UPDATE_DATE, prior_rows.LAST_UPDATE_DATE) AS LAST_UPDATE_DATE,
        prior_rows.SOURCE_SYSTEM_NAME,
        IFF(tax_pers_updates.DIM_ACCOUNT_ID IS NOT NULL, tax_pers_updates.ACCOUNT_TAX_REPORTED_YN, prior_rows.ACCOUNT_TAX_REPORTED_YN) AS ACCOUNT_TAX_REPORTED_YN,
        prior_rows.FCRM_EXTERNAL_ROLE_CODE
    FROM prior_rows
    LEFT JOIN tax_pers_updates
        ON tax_pers_updates.DIM_ACCOUNT_ID = prior_rows.DIM_ACCOUNT_ID
       AND tax_pers_updates.DIM_CUSTOMER_ID = prior_rows.DIM_CUSTOMER_ID
),

-- Session 2: organization tax-owner update. Runs after the person update.
-- Same Use All Values lookup and flag expression as the person update.
tax_org_updates AS (
    SELECT
        after_pers.DIM_ACCOUNT_ID,
        after_pers.DIM_CUSTOMER_ID,
        {{ SESSION_START_TIME() }} AS LAST_UPDATE_DATE,
        IFF(
            after_pers.DIM_ACCOUNT_ID = lkp_tax_account.DIM_ACCOUNT_ID,
            IFF(lkp_tax_customer_org.DIM_CUSTOMER_ID = after_pers.DIM_CUSTOMER_ID, 'Y', 'N'),
            NULL
        ) AS ACCOUNT_TAX_REPORTED_YN
    FROM {{ ref('stg1_acctcommon_opndta') }} sq
    INNER JOIN lkp_tax_account
        ON lkp_tax_account.ACCOUNT_NUMBER = TO_VARCHAR(sq.ACCOUNT)
       AND lkp_tax_account.ACCOUNT_TYPE_CODE = sq.MAJOR_TYPE
    LEFT JOIN lkp_tax_customer_org
        ON lkp_tax_customer_org.CUSTOMER_NUMBER = TO_VARCHAR(sq.ORG_NBR)
    INNER JOIN after_pers
        ON after_pers.DIM_ACCOUNT_ID = lkp_tax_account.DIM_ACCOUNT_ID
    WHERE sq.MAJOR_TYPE IN ('CML', 'CNS', 'MTG', 'CK', 'SAV', 'TD', 'LEAS')
      AND sq.ORG_NBR IS NOT NULL
      AND sq.ETL_LOAD_DATE = (
          SELECT MAX(ETL_LOAD_DATE)
          FROM {{ ref('stg1_acctcommon_opndta') }}
      )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY after_pers.DIM_ACCOUNT_ID, after_pers.DIM_CUSTOMER_ID
        ORDER BY after_pers.DIM_ACCOUNT_ID, after_pers.DIM_CUSTOMER_ID
    ) = 1
),

after_org AS (
    SELECT
        after_pers.DIM_ACCOUNT_ID,
        after_pers.DIM_CUSTOMER_ID,
        after_pers.ACCOUNT_ROLE_CODE,
        after_pers.ACCOUNT_ROLE_DESC,
        after_pers.ROLE_EFFECTIVE_DATE,
        after_pers.ROLE_INACTIVE_DATE,
        after_pers.CREATE_DATE,
        IFF(tax_org_updates.DIM_ACCOUNT_ID IS NOT NULL, tax_org_updates.LAST_UPDATE_DATE, after_pers.LAST_UPDATE_DATE) AS LAST_UPDATE_DATE,
        after_pers.SOURCE_SYSTEM_NAME,
        IFF(tax_org_updates.DIM_ACCOUNT_ID IS NOT NULL, tax_org_updates.ACCOUNT_TAX_REPORTED_YN, after_pers.ACCOUNT_TAX_REPORTED_YN) AS ACCOUNT_TAX_REPORTED_YN,
        after_pers.FCRM_EXTERNAL_ROLE_CODE
    FROM after_pers
    LEFT JOIN tax_org_updates
        ON tax_org_updates.DIM_ACCOUNT_ID = after_pers.DIM_ACCOUNT_ID
       AND tax_org_updates.DIM_CUSTOMER_ID = after_pers.DIM_CUSTOMER_ID
),

sq AS (
    SELECT
        DIM_ACCOUNT_ID,
        DIM_CUSTOMER_ID,
        ACCOUNT_ROLE_CODE,
        ACCOUNT_ROLE_DESC,
        ROLE_EFFECTIVE_DATE,
        ROLE_INACTIVE_DATE,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME,
        ACCOUNT_TAX_REPORTED_YN,
        FCRM_EXTERNAL_ROLE_CODE
    FROM {{ ref('stg2_dim_acct_cust_role_xref') }}
),

-- Dynamic lookup after the tax-flag sessions. Mapping policy on multiple match: Report Error.
lkp_target AS (
    SELECT
        DIM_ACCOUNT_ID,
        DIM_CUSTOMER_ID,
        ACCOUNT_ROLE_CODE,
        ACCOUNT_ROLE_DESC,
        ROLE_EFFECTIVE_DATE,
        ROLE_INACTIVE_DATE,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME,
        ACCOUNT_TAX_REPORTED_YN,
        FCRM_EXTERNAL_ROLE_CODE
    FROM after_org
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY DIM_ACCOUNT_ID, DIM_CUSTOMER_ID, ACCOUNT_ROLE_CODE
        ORDER BY DIM_ACCOUNT_ID, DIM_CUSTOMER_ID, ACCOUNT_ROLE_CODE
    ) = 1
),

classified AS (
    SELECT
        sq.*,
        CASE
            WHEN lkp_target.DIM_ACCOUNT_ID IS NULL THEN 1
            WHEN sq.ACCOUNT_ROLE_DESC IS DISTINCT FROM lkp_target.ACCOUNT_ROLE_DESC
              OR sq.ROLE_EFFECTIVE_DATE IS DISTINCT FROM lkp_target.ROLE_EFFECTIVE_DATE
              OR sq.ROLE_INACTIVE_DATE IS DISTINCT FROM lkp_target.ROLE_INACTIVE_DATE
              OR sq.ACCOUNT_TAX_REPORTED_YN IS DISTINCT FROM lkp_target.ACCOUNT_TAX_REPORTED_YN
              OR sq.FCRM_EXTERNAL_ROLE_CODE IS DISTINCT FROM lkp_target.FCRM_EXTERNAL_ROLE_CODE THEN 2
            ELSE 0
        END AS NEWLOOKUPROW
    FROM sq
    LEFT JOIN lkp_target
        ON lkp_target.DIM_ACCOUNT_ID = sq.DIM_ACCOUNT_ID
       AND lkp_target.DIM_CUSTOMER_ID = sq.DIM_CUSTOMER_ID
       AND lkp_target.ACCOUNT_ROLE_CODE = sq.ACCOUNT_ROLE_CODE
),

insert_rows AS (
    SELECT
        DIM_ACCOUNT_ID,
        DIM_CUSTOMER_ID,
        ACCOUNT_ROLE_CODE,
        ACCOUNT_ROLE_DESC,
        ROLE_EFFECTIVE_DATE,
        ROLE_INACTIVE_DATE,
        CREATE_DATE,
        LAST_UPDATE_DATE,
        SOURCE_SYSTEM_NAME,
        ACCOUNT_TAX_REPORTED_YN,
        FCRM_EXTERNAL_ROLE_CODE
    FROM classified
    WHERE NEWLOOKUPROW = 1
),

update_rows AS (
    SELECT
        classified.DIM_ACCOUNT_ID,
        classified.DIM_CUSTOMER_ID,
        classified.ACCOUNT_ROLE_CODE,
        classified.ACCOUNT_ROLE_DESC,
        classified.ROLE_EFFECTIVE_DATE,
        classified.ROLE_INACTIVE_DATE,
        lkp_target.CREATE_DATE,
        classified.LAST_UPDATE_DATE,
        lkp_target.SOURCE_SYSTEM_NAME,
        classified.ACCOUNT_TAX_REPORTED_YN,
        classified.FCRM_EXTERNAL_ROLE_CODE
    FROM classified
    INNER JOIN lkp_target
        ON lkp_target.DIM_ACCOUNT_ID = classified.DIM_ACCOUNT_ID
       AND lkp_target.DIM_CUSTOMER_ID = classified.DIM_CUSTOMER_ID
       AND lkp_target.ACCOUNT_ROLE_CODE = classified.ACCOUNT_ROLE_CODE
    WHERE classified.NEWLOOKUPROW = 2
),

unchanged_rows AS (
    SELECT
        lkp_target.DIM_ACCOUNT_ID,
        lkp_target.DIM_CUSTOMER_ID,
        lkp_target.ACCOUNT_ROLE_CODE,
        lkp_target.ACCOUNT_ROLE_DESC,
        lkp_target.ROLE_EFFECTIVE_DATE,
        lkp_target.ROLE_INACTIVE_DATE,
        lkp_target.CREATE_DATE,
        lkp_target.LAST_UPDATE_DATE,
        lkp_target.SOURCE_SYSTEM_NAME,
        lkp_target.ACCOUNT_TAX_REPORTED_YN,
        lkp_target.FCRM_EXTERNAL_ROLE_CODE
    FROM lkp_target
    WHERE NOT EXISTS (
        SELECT 1
        FROM classified
        WHERE classified.DIM_ACCOUNT_ID = lkp_target.DIM_ACCOUNT_ID
          AND classified.DIM_CUSTOMER_ID = lkp_target.DIM_CUSTOMER_ID
          AND classified.ACCOUNT_ROLE_CODE = lkp_target.ACCOUNT_ROLE_CODE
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
        CAST(NULL AS NUMBER) AS DIM_ACCOUNT_ID,
        CAST(NULL AS NUMBER) AS DIM_CUSTOMER_ID,
        CAST(NULL AS VARCHAR) AS ACCOUNT_ROLE_CODE,
        CAST(NULL AS VARCHAR) AS ACCOUNT_ROLE_DESC,
        CAST(NULL AS TIMESTAMP) AS ROLE_EFFECTIVE_DATE,
        CAST(NULL AS TIMESTAMP) AS ROLE_INACTIVE_DATE,
        CAST(NULL AS TIMESTAMP) AS CREATE_DATE,
        CAST(NULL AS TIMESTAMP) AS LAST_UPDATE_DATE,
        CAST(NULL AS VARCHAR) AS SOURCE_SYSTEM_NAME,
        CAST(NULL AS VARCHAR) AS ACCOUNT_TAX_REPORTED_YN,
        CAST(NULL AS VARCHAR) AS FCRM_EXTERNAL_ROLE_CODE,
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
        natural_keys=['DIM_ACCOUNT_ID', 'DIM_CUSTOMER_ID', 'ACCOUNT_ROLE_CODE'],
        columns=['DIM_ACCOUNT_ID', 'DIM_CUSTOMER_ID', 'ACCOUNT_ROLE_CODE', 'ACCOUNT_ROLE_DESC', 'ROLE_EFFECTIVE_DATE', 'ROLE_INACTIVE_DATE', 'CREATE_DATE', 'LAST_UPDATE_DATE', 'SOURCE_SYSTEM_NAME', 'ACCOUNT_TAX_REPORTED_YN', 'FCRM_EXTERNAL_ROLE_CODE'],
        surrogate_key='DIM_ACCOUNT_ID'
    ) }}
)

SELECT * FROM final
