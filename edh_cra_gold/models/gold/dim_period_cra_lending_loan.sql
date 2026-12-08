-- One gold model for one target.
-- Informatica mapping m_INSERT_TXG_DIM_PERIOD_CRA_LENDNG_LOAN
-- Legacy target DIMDW.TXG_DIM_PERIOD_CRA_LENDNG_LOAN (the workflow spells LENDNG).
-- This model reads the daily gold model, which is what the mapping does.
-- It does not read silver a second time.

{{ config(
    unique_key='dim_period_v_id',
    meta={
        'legacy_mapping': 'm_INSERT_TXG_DIM_PERIOD_CRA_LENDNG_LOAN',
        'legacy_target': 'TXG_DIM_PERIOD_CRA_LENDNG_LOAN',
        'business_keys': ['dim_period_v_id', 'dim_account_id'],
        'scd_type': 'SNAPSHOT',
        'source_name': 'CRA'
    }
) }}

with latest_daily_date as (
    select max(daily.dim_as_of_date_v_id) as dim_as_of_date_v_id
    from {{ ref('dim_daily_cra_lending_loan') }} as daily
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
    cast(daily.cra_qualified_flag as varchar(1)) as cra_qualified_flag,
    cast(daily.rent_roll_flag as varchar(1)) as rent_roll_flag,
    cast(daily.basis_code as varchar(30)) as basis_code,
    cast(daily.basis_description as varchar(50)) as basis_description,
    cast(daily.program_description as varchar(99)) as program_description,
    cast(daily.units_above_high_home_rent as number(10, 0)) as units_above_high_home_rent,
    cast(daily.units_below_high_home_rent as number(10, 0)) as units_below_high_home_rent,
    cast(daily.units_below_fair_market_rent as number(10, 0)) as units_below_fair_market_rent,
    cast(daily.pct_units_below_fair_market as number(12, 2)) as pct_units_below_fair_market,
    cast(daily.fdic_cd_loan_amount as number(19, 4)) as fdic_cd_loan_amount,
    cast(daily.afford_units_pre_orig as number(10, 0)) as afford_units_pre_orig,
    cast(daily.afford_units_orig as number(10, 0)) as afford_units_orig,
    cast(daily.afford_units_pre_walk_in as number(10, 0)) as afford_units_pre_walk_in,
    cast(daily.housing_pres_dept_at_risk_yn as varchar(1)) as housing_pres_dept_at_risk_yn,
    cast(daily.last_user_updated_cra as varchar(100)) as last_user_updated_cra,
    cast(daily.program_affordable_units as number(10, 0)) as program_affordable_units,
    cast(daily.cra_cashout_amount as number(19, 4)) as cra_cashout_amount,
    cast(daily.dep_fin_service_cd_amount as number(19, 4)) as dep_fin_service_cd_amount,
    cast(daily.create_date as timestamp_ntz) as create_date,
    cast(daily.source_system_name as varchar(20)) as source_system_name
from {{ ref('dim_daily_cra_lending_loan') }} as daily
inner join latest_daily_date
    on latest_daily_date.dim_as_of_date_v_id = daily.dim_as_of_date_v_id
cross join period_date
