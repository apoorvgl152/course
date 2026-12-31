-- DIM table: DIM_DLY_RES_MTG_LOAN_ACCT
-- Informatica workflow: wf_DIM_ACCOUNT
-- Informatica target: TXG_DIM_DLY_RES_MTG_LOAN_ACCT
-- The converted target model is txg_dim_dly_res_mtg_loan_acct.
-- This model uses the DIM table name and returns that target unchanged.

{{ config(materialized='view') }}

select *
from {{ ref('txg_dim_dly_res_mtg_loan_acct') }}
