-- Stage 1 source model for STG1_PERSPERSTYP_OPNDTA.
-- Workflow: wf_DIM_CUSTOMER_PERSON_TYPE_XREF
-- Source for m_INSERT_STG2_DIM_CUST_PERS_TYPE_XREF.
-- Columns follow the Informatica source definition.
-- The mapping source-qualifier filter stays in the downstream mapping model.

{{ config(materialized='view') }}

select
        ETL_LOAD_DATE,
        AS_OF_DATE,
        PERSNBR,
        EFFDATE,
        PERSTYPCD,
        INACTIVEDATE,
        DATELASTMAINT,
        SOURCE_SYSTEM_NAME
from {{ source('brz', 'stg1_persperstyp_opndta') }}
