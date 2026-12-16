-- Mapping: m_INSERT_STG2_DIM_ALM_LCR_PRODUCT
-- File: wf_DIM_ALM_LCR_PRODUCT.txt
-- Loads the latest file slice from STG1_ALM_LCR_PRODUCT_FILE into STG2_DIM_ALM_LCR_PRODUCT.
-- This is a dimension staging table, not a fact.
{{ config(materialized='table', schema='stagewm') }}

with product_file as (
    select *
    from {{ source('stagewm', 'stg1_alm_lcr_product_file') }}
),
latest as (
    select max(etl_load_date) as etl_load_date
    from product_file
)
select
    case
        when try_to_number(account_type_code) is not null
            then lpad(account_type_code, 2, '0')
        else account_type_code
    end::varchar(4) as account_type_code,
    product_code::varchar(10) as product_code,
    minimum_balance::number(15, 2) as minimum_balance,
    maximum_balance::number(15, 2) as maximum_balance,
    alm_product_description::varchar(50) as alm_product_description,
    active_record_yn::varchar(1) as active_record_yn,
    cast('{{ run_started_at.strftime("%Y-%m-%d %H:%M:%S") }}' as date) as create_date,
    cast('{{ run_started_at.strftime("%Y-%m-%d %H:%M:%S") }}' as date) as last_update_date,
    source_system_name::varchar(20) as source_system_name,
    transactional_account_flag::varchar(1) as transactional_account_yn_flag
from product_file
where etl_load_date = (select etl_load_date from latest)
