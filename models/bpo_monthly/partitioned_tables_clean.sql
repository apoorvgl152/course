-- Mapping: m_DROP_AND_ADD_PARTITIONS
-- File: wf_MONTHLY_BPO_FILES_STG1.txt (309 lines; only the start was readable)
-- This model is only the visible validation. The filter's target, and any
-- drop or add of partitions, was not on screen, so it is not invented here.
{{ config(materialized='view') }}

with parms as (
    select
        case
            when table_name is null then ''
            else upper(trim(table_name))
        end as table_name,
        case
            when load_freq is null then '1'
            else upper(trim(load_freq))
        end as load_freq,
        case
            when number_of_partitions is null or number_of_partitions < 1 then 1
            else number_of_partitions
        end as number_of_partitions,
        case
            when owner is null then ''
            else upper(trim(owner))
        end as owner,
        cast(current_timestamp() as date) as partition_date
    from {{ source('bpo_files', 'partitioned_tables') }}
)
select *
from parms
where load_freq in ('D', 'W', 'M')
  and table_name <> ''
  and owner <> ''
