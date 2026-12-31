# ITEMS TO VERIFY

Stage 1 models were generated only where an Informatica `SOURCE` definition supplied the full column list. The tables below are assigned to a DIM target, but the supplied workflow files do not contain that source definition. No Stage 1 SQL was created for them, and lookup ports were not used as a substitute column list.

## DIM_DLY_RES_MTG_LOAN_ACCT

Supplied workflow: `wf_DIM_ACCOUNT_3__b0df.XML`, mapping `m_INSERT_TXG_DIM_DLY_RES_MTG_LOAN_ACCT`.

The mapping source definition present in that XML is `STG1_ACCTCOMMONLOAN_OPNDTA`. The existing model `stg1_acctcommonloan_opndta.sql` matches that source definition.

### Lookup tables with no SOURCE definition

These tables appear only as lookup procedures. Lookup ports are incomplete and are not an Informatica source definition.

1. `STG1_ACCTUSERDEFINED_OPNDTA`
   - Missing: `SOURCE` definition and full column list.
   - Lookup ports observed across `wf_DIM_ACCOUNT`: `ACCTNBR`, `AS_OF_DATE`, `CLIENT_NBR`, `ETL_LOAD_DATE`, `LAST_MTN_DATE`, `PROD_DT`, `SOURCE_SYSTEM_NAME`, `USERFIELDCD`, `USERFIELDDESC`, `USERFIELDVALUEDESC`, `VALUE`.
   - Blocked model: `stg1_acctuserdefined_opndta.sql`.

2. `STG1_ACCTGROUPVIEW_OPNDTA`
   - Missing: `SOURCE` definition and full column list.
   - Lookup ports observed in `LKP_STG1_ACCTGROUPVIEW_OPNDTA`: `ACCOUNT_NUMBER`, `INVR_EXTERNAL_ACCOUNT`.
   - Blocked model: `stg1_acctgroupview_opndta.sql`.

3. `STG1_ACCTRATEHIST_OPNDTA`
   - Missing: `SOURCE` definition and full column list.
   - Lookup ports observed: `ACCTNBR`, `EFFDATE`, `INACTIVEDATE`, `INTRATE`.
   - Blocked model: `stg1_acctratehist_opndta.sql`.

4. `STG1_ACCTPMTHIST_OPNDTA`
   - Missing: `SOURCE` definition and full column list.
   - Lookup ports observed: `ACCTNBR`, `EFFDATE`, `INACTIVEDATE`, `PMTAMT`, `PMTCALPERIODCD`, `PMTTYPCD`.
   - Blocked model: `stg1_acctpmthist_opndta.sql`.

### Assigned tables absent from the supplied files

No `SOURCE` definition, lookup, or column list was found for:

1. `STG1_ACCTYTDHIST_OPNDTA` — blocked model `stg1_acctytdhist_opndta.sql`
2. `STG1_ACCTLOANLTV_OPNDTA` — blocked model `stg1_acctloanltv_opndta.sql`
3. `STG1_BAL_PYMT_INFO_OPNDTA` — blocked model `stg1_bal_pymt_info_opndta.sql`
4. `STG1_ACCTCALCVAR_OPNDTA` — blocked model `stg1_acctcalcvar_opndta.sql`
5. `STG1_YTD_PRINCIPAL_PAID_OPNDTA` — blocked model `stg1_ytd_principal_paid_opndta.sql`
6. `STG1_ACCTINTHIST_OPNDTA` — blocked model `stg1_acctinthist_opndta.sql`
7. `STG1_PROPERTYRECORDS_OPNDTA` — blocked model `stg1_propertyrecords_opndta.sql`

`models/schema.yml` declares `stg1_int_hist_info_opndta`. That name is not `STG1_ACCTINTHIST_OPNDTA`, and it was not used as a substitute.

## DIM_FCRM_BANK

Assigned source table: `STG1_TBL_SEC_USER_LMS`.

- Missing: any source definition, column list, or mention of `STG1_TBL_SEC_USER_LMS` in the supplied files.
- Blocked model: `stg1_tbl_sec_user_lms.sql`.

The supplied FCRM file `wf_INSERT_DIM_FCRM_BANK_2__9d6f.txt` defines a different source, `STG1_D010069_DOVETAIL_TXN_FILE`. That table was not substituted for `STG1_TBL_SEC_USER_LMS`, and no Stage 1 model was created for it in this assignment.

## Files referenced but not supplied

- `schema(1).yml` was not present in the repository or the uploaded files. The project source file reviewed was `models/schema.yml`.

## Dimension conversion notes

- `wf_DIM_ACCOUNT` loads `TXG_DIM_DLY_RES_MTG_LOAN_ACCT`. The converted target model is `txg_dim_dly_res_mtg_loan_acct`. `dim_dly_res_mtg_loan_acct` uses the assigned DIM table name and reads that target. No separate `DIM_DLY_RES_MTG_LOAN_ACCT` target is defined in the workflow.
- `DIM_FCRM_BANK` is already modeled as `dim_fcrm_bank` from `STG1_D010069_DOVETAIL_TXN_FILE`.
- `STG1_EXTINTFVARFROMTO_OPNDTA` is a lookup in the role workflow. The XML has no `SOURCE` definition for it. The Stage 2 model reads the lookup columns named on the lookup transformation.
- Deposit role lookup `LKP_STG1_ACCTACCTROLEPERS_OPNDTA` is called with account and person, but the lookup condition is `PERSNBR = I_PERSNBR`.
- Tax-flag update mappings write `DIM_ACCOUNT_ID` and `DIM_CUSTOMER_ID` and do not map `ACCOUNT_ROLE_CODE`.
- Dynamic lookups say Report Error on multiple match. The models keep one row and mark `-- VERIFY MULTIPLE-MATCH POLICY`.
- Lookup mappings do not add a Type 2 current-record filter. Type 2 runs still compare against the current dimension row inside the dimension models.

## Existing Stage 1 models reviewed

These models match the Informatica source definitions, including original column spelling and order. They were left unchanged.

- `stg1_acctcommonloan_opndta.sql` — 329 columns
- `stg1_acctacctroleorg_opndta.sql` — 11 columns
- `stg1_acctacctrolepers_opndta.sql` — 11 columns
- `stg1_acctcommondeposit_opndta.sql` — 203 columns, including source spelling `ZIP_SUFFFIX`
- `stg1_acctcommon_opndta.sql` — 142 columns
- `stg1_persperstyp_opndta.sql` — 8 columns
