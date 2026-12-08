-- One gold model for one target.
-- Informatica mapping m_INSERT_TXG_DIM_DAILY_CRA_LENDING_LOAN
-- Legacy target DIMDW.TXG_DIM_DAILY_CRA_LENDING_LOAN
-- Driving source is silver loan. Basis, account, and date are lookups, not extra models.

{{ config(
    unique_key='dim_as_of_date_v_id',
    meta={
        'legacy_mapping': 'm_INSERT_TXG_DIM_DAILY_CRA_LENDING_LOAN',
        'legacy_target': 'TXG_DIM_DAILY_CRA_LENDING_LOAN',
        'business_keys': ['dim_as_of_date_v_id', 'dim_account_id'],
        'scd_type': 'SNAPSHOT',
        'source_name': 'CRA'
    }
) }}

with loan as (
    select *
    from {{ read_silver(ref('silver_loan_cra'), 'TYPE2', true) }}
),

basis as (
    select
        db_value,
        description
    from {{ read_silver(ref('silver_basis_cra'), 'TYPE2', false) }}
    qualify row_number() over (
        partition by upper(db_value)
        order by description
    ) = 1
),

dates as (
    select
        dim_date_id,
        calendar_date
    from {{ source('edh_gold_conformed', 'dim_date') }}
    qualify row_number() over (
        partition by calendar_date
        order by dim_date_id
    ) = 1
),

accounts as (
    select
        dim_account_id,
        account_number,
        source_system_name,
        account_type_code
    from {{ source('edh_gold_conformed', 'dim_account') }}
    where upper(source_system_name) in (
            upper('{{ var("pfsc_source_system_name") }}'),
            upper('{{ var("fiservod_source_system_name") }}')
        )
        and upper(account_type_code) in (
            upper('{{ var("pfsc_account_type_code") }}'),
            upper('{{ var("cml_account_type_code") }}')
        )
    qualify row_number() over (
        partition by upper(account_number), upper(source_system_name), upper(account_type_code)
        order by dim_account_id
    ) = 1
),

shaped as (
    select
        loan.*,
        {{ account_source_system('loan.loan_acct_type') }} as lookup_source_system_name,
        {{ account_type_code('loan.loan_acct_type') }} as lookup_account_type_code
    from loan
)

select
    cast(dates.dim_date_id as number(15, 0)) as dim_as_of_date_v_id,
    cast(
        coalesce(accounts.dim_account_id, {{ var('missing_account_id') }}) as number(15, 0)
    ) as dim_account_id,
    cast(shaped.craqualified as varchar(1)) as cra_qualified_flag,
    cast(shaped.rentroll as varchar(1)) as rent_roll_flag,
    cast(shaped.basis as varchar(30)) as basis_code,
    cast(basis.description as varchar(50)) as basis_description,
    cast(shaped.programs as varchar(99)) as program_description,
    cast(shaped.unitabove as number(10, 0)) as units_above_high_home_rent,
    cast(shaped.unitbelow as number(10, 0)) as units_below_high_home_rent,
    cast(shaped.fairmarketbelow as number(10, 0)) as units_below_fair_market_rent,
    cast(shaped.fairmarketpercent as number(12, 2)) as pct_units_below_fair_market,
    cast(shaped.fdic_total as number(19, 4)) as fdic_cd_loan_amount,
    cast(shaped.affordpre as number(10, 0)) as afford_units_pre_orig,
    cast(shaped.affordorig as number(10, 0)) as afford_units_orig,
    cast(shaped.affordwalkin as number(10, 0)) as afford_units_pre_walk_in,
    cast(shaped.hpd as varchar(1)) as housing_pres_dept_at_risk_yn,
    cast(shaped.updateuser as varchar(100)) as last_user_updated_cra,
    cast(shaped.affordableunits as number(10, 0)) as program_affordable_units,
    cast(shaped.cashoutamt as number(19, 4)) as cra_cashout_amount,
    cast(shaped.dfs_total as number(19, 4)) as dep_fin_service_cd_amount,
    cast('{{ run_started_at.strftime("%Y-%m-%d %H:%M:%S") }}' as timestamp_ntz) as create_date,
    cast(shaped.source_system_name as varchar(20)) as source_system_name
from shaped
left join dates
    on dates.calendar_date = shaped.as_of_date
left join accounts
    on upper(accounts.account_number) = upper(shaped.loan_acct_nbr)
    and upper(accounts.source_system_name) = upper(shaped.lookup_source_system_name)
    and upper(accounts.account_type_code) = upper(shaped.lookup_account_type_code)
left join basis
    on upper(basis.db_value) = upper(shaped.basis)
where coalesce(accounts.dim_account_id, {{ var('missing_account_id') }}) <> {{ var('missing_account_id') }}
