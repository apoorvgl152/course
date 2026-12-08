-- One gold model for one target.
-- Informatica mapping m_INSERT_TXG_DIM_PERIOD_CRA_ATTACHMENTS
-- Legacy target DIMDW.TXG_DIM_PERIOD_CRA_ATTACHMENTS
-- Reads the daily attachment model and keeps the latest daily date on or before as_of_date.

{{ config(
    unique_key='dim_period_v_id',
    meta={
        'legacy_mapping': 'm_INSERT_TXG_DIM_PERIOD_CRA_ATTACHMENTS',
        'legacy_target': 'TXG_DIM_PERIOD_CRA_ATTACHMENTS',
        'business_keys': ['dim_period_v_id', 'dim_account_id', 'cra_attach_name', 'cra_attach_path'],
        'scd_type': 'SNAPSHOT',
        'source_name': 'CRA'
    }
) }}

with latest_daily_date as (
    select max(daily.dim_as_of_date_v_id) as dim_as_of_date_v_id
    from {{ ref('dim_daily_cra_attachments') }} as daily
    inner join {{ source('edh_gold_conformed', 'dim_as_of_date') }} as as_of
        on as_of.dim_as_of_date_v_id = daily.dim_as_of_date_v_id
    where as_of.as_of_calendar_date <= to_date('{{ var("as_of_date") }}', 'MM/DD/YYYY')
),

period_date as (
    select dim_date_id
    from {{ source('edh_gold_conformed', 'dim_date') }}
    where calendar_date = to_date('{{ var("as_of_date") }}', 'MM/DD/YYYY')
    qualify row_number() over (order by dim_date_id) = 1
)

select
    cast(period_date.dim_date_id as number(15, 0)) as dim_period_v_id,
    cast(daily.dim_account_id as number(15, 0)) as dim_account_id,
    cast(daily.cra_attach_type as varchar(30)) as cra_attach_type,
    cast(daily.cra_attach_name as varchar(50)) as cra_attach_name,
    cast(daily.cra_attach_path as varchar(255)) as cra_attach_path,
    cast(daily.cra_file_type as varchar(100)) as cra_file_type,
    cast(daily.create_date as timestamp_ntz) as create_date,
    cast(daily.source_system_name as varchar(20)) as source_system_name
from {{ ref('dim_daily_cra_attachments') }} as daily
inner join latest_daily_date
    on latest_daily_date.dim_as_of_date_v_id = daily.dim_as_of_date_v_id
cross join period_date
