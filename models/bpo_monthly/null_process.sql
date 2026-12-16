-- Mapping: m_NULL_PROCESS
-- Files: wf_MONTHLY_BPO_FILES_STG1_parent.txt and wf_MONTHLY_BPO_FILES_DIMENSIONS.txt
-- Both files are the same 28-line dummy. A flat file with one string column
-- is copied through an expression into another flat file. No table is loaded.
{{ config(materialized='view') }}

select
    dummy_field
from {{ source('bpo_files', 'dummy_in') }}
