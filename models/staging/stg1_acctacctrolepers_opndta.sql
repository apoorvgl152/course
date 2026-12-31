-- Stage 1 source model for STG1_ACCTACCTROLEPERS_OPNDTA.
-- Workflow: wf_DIM_ACCT_CUST_ROLE_XREF
-- Source for m_INSERT_STG2_DIM_ACCT_CUST_ROLE_XREF_PERS, and lookup source for the deposit and acctcommon STG2 mappings.
-- Columns follow the Informatica source definition.
-- The latest ETL_LOAD_DATE filter stays in the downstream mapping models.

{{ config(materialized='view') }}

select
        ETL_LOAD_DATE,
        AS_OF_DATE,
        ACCTNBR,
        ACCTROLECD,
        EFFDATE,
        PERSNBR,
        INACTIVEDATE,
        DATELASTMAINT,
        LOANLBLTYPCT,
        LOANLBLTYAMT,
        SOURCE_SYSTEM_NAME
from {{ source('brz', 'stg1_acctacctrolepers_opndta') }}
