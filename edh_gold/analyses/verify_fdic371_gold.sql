-- Run these in Snowflake after a real dbt run or stored-procedure call.
-- They were not executed in this workspace. There is no Snowflake connection here.

-- 1. The Gold table has the common load date and both source load dates.
select column_name, data_type, is_nullable
from EDH_POC_DB.INFORMATION_SCHEMA.COLUMNS
where table_schema = 'GOLD'
  and table_name = 'GOLD_TXG_RPT_FDIC371_QFC_CNTRPRT_NT'
  and column_name in (
      'ETL_LOAD_DATE',
      'POSITION_ETL_LOAD_DATE',
      'VALUATION_ETL_LOAD_DATE',
      'CHATHAM_REFERENCE_NUMBER'
  )
order by column_name;

-- 2. A row stores both source dates, and the common date is the later of the two
--    when neither date is null.
select
    CHATHAM_REFERENCE_NUMBER,
    POSITION_ETL_LOAD_DATE,
    VALUATION_ETL_LOAD_DATE,
    ETL_LOAD_DATE
from EDH_POC_DB.GOLD.GOLD_TXG_RPT_FDIC371_QFC_CNTRPRT_NT
where ETL_LOAD_DATE is distinct from greatest(POSITION_ETL_LOAD_DATE, VALUATION_ETL_LOAD_DATE);

-- 3. The same key and the same pair of source dates was not appended twice.
select
    CHATHAM_REFERENCE_NUMBER,
    POSITION_ETL_LOAD_DATE,
    VALUATION_ETL_LOAD_DATE,
    count(*) as row_count
from EDH_POC_DB.GOLD.GOLD_TXG_RPT_FDIC371_QFC_CNTRPRT_NT
group by 1, 2, 3
having count(*) > 1;

-- 4. Metadata logs for this model. The procedure's exact filter is not in the
--    supplied files. These queries match the log columns used by the EDH scripts.
select JOB_LOG_ID, JOB_ID, SOURCE_NAME, LOG_ENTITY, STATUS, START_TIME, END_TIME, MESSAGE, LAYER
from EDH_POC_DB.METADATA_CONFIG.JOB_LOG
where LOG_ENTITY ilike '%FDIC371%'
   or MESSAGE ilike '%GOLD_TXG_RPT_FDIC371_QFC_CNTRPRT_NT%'
order by START_TIME desc;

select OBJECT_LOG_ID, JOB_ID, OBJECT_ID, STATUS, SOURCE_RECORD_COUNT, INSERTED_RECORD_COUNT, MESSAGE, LAYER
from EDH_POC_DB.METADATA_CONFIG.OBJECT_LOG
where OBJECT_ID ilike '%FDIC371%'
   or MESSAGE ilike '%GOLD_TXG_RPT_FDIC371_QFC_CNTRPRT_NT%'
order by START_TIME desc;

-- 5. If an older Gold table exists without ETL_LOAD_DATE, dbt append cannot add
--    the column by itself when on_schema_change is not set. Full-refresh, or an
--    ALTER reviewed by the team, is required before the next incremental run.
-- alter table EDH_POC_DB.GOLD.GOLD_TXG_RPT_FDIC371_QFC_CNTRPRT_NT
--   add column if not exists ETL_LOAD_DATE timestamp_ntz;
-- Do not run that ALTER until the existing column type is confirmed.
