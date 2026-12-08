-- One gold model for one target.
-- Informatica mapping m_INSERT_TXG_DIM_DAILY_CRA_ATTACHMENTS
-- Legacy target DIMDW.TXG_DIM_DAILY_CRA_ATTACHMENTS
-- The loan lookup supplies the account number and account type. Attachments do not carry them.

{{ config(
    unique_key='dim_as_of_date_v_id',
    meta={
        'legacy_mapping': 'm_INSERT_TXG_DIM_DAILY_CRA_ATTACHMENTS',
        'legacy_target': 'TXG_DIM_DAILY_CRA_ATTACHMENTS',
        'business_keys': ['dim_as_of_date_v_id', 'dim_account_id', 'cra_attach_name', 'cra_attach_path'],
        'scd_type': 'SNAPSHOT',
        'source_name': 'CRA'
    }
) }}

with attachments as (
    select *
    from {{ read_silver(ref('silver_attachments_cra'), 'TYPE2', true) }}
),

loan as (
    select
        cra_id,
        loan_acct_type,
        loan_acct_nbr
    from {{ read_silver(ref('silver_loan_cra'), 'TYPE2', true) }}
    qualify row_number() over (
        partition by cra_id
        order by loan_acct_nbr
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
        attachments.*,
        loan.loan_acct_nbr,
        {{ account_source_system('loan.loan_acct_type') }} as lookup_source_system_name,
        {{ account_type_code('loan.loan_acct_type') }} as lookup_account_type_code
    from attachments
    left join loan
        on loan.cra_id = attachments.loanid
)

select
    cast(dates.dim_date_id as number(15, 0)) as dim_as_of_date_v_id,
    cast(
        coalesce(accounts.dim_account_id, {{ var('missing_account_id') }}) as number(15, 0)
    ) as dim_account_id,
    cast(shaped.attachtype as varchar(30)) as cra_attach_type,
    cast(shaped.attachname as varchar(50)) as cra_attach_name,
    cast(shaped.attachpath as varchar(255)) as cra_attach_path,
    cast(shaped.filetype as varchar(100)) as cra_file_type,
    cast('{{ run_started_at.strftime("%Y-%m-%d %H:%M:%S") }}' as timestamp_ntz) as create_date,
    cast(shaped.source_system_name as varchar(20)) as source_system_name
from shaped
left join dates
    on dates.calendar_date = shaped.as_of_date
left join accounts
    on upper(accounts.account_number) = upper(shaped.loan_acct_nbr)
    and upper(accounts.source_system_name) = upper(shaped.lookup_source_system_name)
    and upper(accounts.account_type_code) = upper(shaped.lookup_account_type_code)
where coalesce(accounts.dim_account_id, {{ var('missing_account_id') }}) <> {{ var('missing_account_id') }}
