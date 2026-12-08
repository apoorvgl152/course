select dim_account_id
from {{ ref('dim_daily_cra_attachments') }}
where dim_account_id = {{ var('missing_account_id') }}
