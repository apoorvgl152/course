-- Gold model for GOLD_TXG_RPT_FDIC371_QFC_CNTRPRT_NT.
--
-- Reconstructed from the implementation note, not from an Informatica mapping
-- export. That export was not in the supplied files.
--
-- Confirmed from the note:
--   sources joined on CHATHAM_REFERENCE_NUMBER
--   POSITION_ETL_LOAD_DATE from the position source ETL_LOAD_DATE
--   VALUATION_ETL_LOAD_DATE from the valuation source ETL_LOAD_DATE
--   a common ETL_LOAD_DATE
--
-- Not confirmed, and therefore not selected:
--   AS_OF_DATE, LEGAL_ENTITY_IDENTIFIER, COUNTERPARTY_LGL_ENTITY_ID,
--   TERMINATION_VALUE, CURRENT_COUNTERPARTY, EXECUTING_COUNTERPARTY,
--   PRODUCT, COUNTERPARTY
-- The note names those columns and does not say which source owns each one.

{{ config(
    materialized='incremental',
    incremental_strategy='append',
    schema='GOLD',
    alias='GOLD_TXG_RPT_FDIC371_QFC_CNTRPRT_NT'
) }}

with src_position as (

    {{ get_latest_unprocessed_silver_records(
        source_relation=source('silver', 'SLV_POSITIONLVL_371_CHATHAM'),
        target_relation=this,
        business_key_column='CHATHAM_REFERENCE_NUMBER',
        target_etl_load_date_column='POSITION_ETL_LOAD_DATE',
        apply_target_filter=false
    ) }}

),

src_valuation as (

    {{ get_latest_unprocessed_silver_records(
        source_relation=source('silver', 'SLV_VALUATION_HEDGES_CHATHAM'),
        target_relation=this,
        business_key_column='CHATHAM_REFERENCE_NUMBER',
        target_etl_load_date_column='VALUATION_ETL_LOAD_DATE',
        apply_target_filter=false
    ) }}

),

source_join as (

    select
        p.CHATHAM_REFERENCE_NUMBER,
        p.ETL_LOAD_DATE as POSITION_ETL_LOAD_DATE,
        v.ETL_LOAD_DATE as VALUATION_ETL_LOAD_DATE,
        greatest(p.ETL_LOAD_DATE, v.ETL_LOAD_DATE) as ETL_LOAD_DATE
    from src_position as p
    inner join src_valuation as v
        on p.CHATHAM_REFERENCE_NUMBER = v.CHATHAM_REFERENCE_NUMBER

),

unprocessed as (

    select joined.*
    from source_join as joined
    {%- if is_incremental() %}
    left join (
        select
            CHATHAM_REFERENCE_NUMBER as business_key,
            max(POSITION_ETL_LOAD_DATE) as max_position_etl_load_date,
            max(VALUATION_ETL_LOAD_DATE) as max_valuation_etl_load_date
        from {{ this }}
        group by CHATHAM_REFERENCE_NUMBER
    ) as already_loaded
        on already_loaded.business_key = joined.CHATHAM_REFERENCE_NUMBER
    where already_loaded.business_key is null
        or joined.POSITION_ETL_LOAD_DATE > already_loaded.max_position_etl_load_date
        or joined.VALUATION_ETL_LOAD_DATE > already_loaded.max_valuation_etl_load_date
    {%- endif %}

)

select
    CHATHAM_REFERENCE_NUMBER,
    POSITION_ETL_LOAD_DATE,
    VALUATION_ETL_LOAD_DATE,
    ETL_LOAD_DATE
from unprocessed
