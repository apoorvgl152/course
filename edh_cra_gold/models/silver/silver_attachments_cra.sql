-- EDH silver contract for CRA attachments.
-- Legacy source: STAGEDW.STG1_ATTACHMENTS_CRA.

select
    cast(etl_load_date as date) as etl_load_date,
    cast(as_of_date as date) as as_of_date,
    cast(is_current_flag as boolean) as is_current_flag,
    cast(attach_id as number(38, 0)) as attach_id,
    cast(loanid as number(38, 0)) as loanid,
    cast(attachtype as varchar(30)) as attachtype,
    cast(attachname as varchar(50)) as attachname,
    cast(attachpath as varchar(255)) as attachpath,
    cast(filetype as varchar(100)) as filetype,
    cast(deleted as varchar(1)) as deleted,
    cast(source_system_name as varchar(20)) as source_system_name
from {{ source('edh_silver', 'attachments_cra') }}
