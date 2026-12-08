-- EDH silver contract for the CRA basis lookup.
-- Legacy lookup table: STAGEDW.STG1_BASIS_CRA.
-- The daily loan mapping uses DB_VALUE and DESCRIPTION only.
-- The rest of the legacy basis table is not in the dimension workflow export.

select
    cast(etl_load_date as date) as etl_load_date,
    cast(as_of_date as date) as as_of_date,
    cast(is_current_flag as boolean) as is_current_flag,
    cast(db_value as varchar(5)) as db_value,
    cast(description as varchar(50)) as description
from {{ source('edh_silver', 'basis_cra') }}
