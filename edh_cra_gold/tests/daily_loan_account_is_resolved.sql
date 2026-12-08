-- Router VALID_RECORDS keeps DIM_ACCOUNT_ID <> 0. A zero here means the filter was dropped.
select dim_account_id
from {{ ref('dim_daily_cra_lending_loan') }}
where dim_account_id = {{ var('missing_account_id') }}
