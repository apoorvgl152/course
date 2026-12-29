-- Mapping: m_INSERT_TXG_DIM_DLY_RES_MTG_LOAN_ACCT
-- Target: TXG_DIM_DLY_RES_MTG_LOAN_ACCT
-- Source STG1_ACCTCOMMONLOAN_OPNDTA -> CTE stg1_acctcommonloan_opndta
-- Source Qualifier SQ_STG1_ACCTCOMMONLOAN_OPNDTA -> CTE sq_stg1_acctcommonloan_opndta
-- Lookup LKP_STG1_ACCTGROUPVIEW_OPNDTA -> CTE lkp_stg1_acctgroupview_opndta
-- Lookup LKP_STG1_ACCTUSERDEFINED_ARMC -> CTE lkp_stg1_acctuserdefined_armc
-- Lookup LKP_DIM_DATE -> CTE lkp_dim_date
-- Lookup LKP_STG1_ACCTUSERDEFINED_MERS_NBR -> CTE lkp_stg1_acctuserdefined_mers_nbr
-- Lookup LKP_STG1_ACCTUSERDEFINED_MFRS -> CTE lkp_stg1_acctuserdefined_mfrs
-- Lookup LKP_DIM_ACCOUNT -> CTE lkp_dim_account
-- Lookup join LKP_STG1_ACCTGROUPVIEW_OPNDTA LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_ARMC LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_MERS_NBR LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_MFRS LEFT JOIN in CTE sq_joined
-- Expression EXP_FORMAT_FOR_LOOKUP -> CTE exp_format_for_lookup
-- Expression EXP_FORMAT_COLUMNS variables -> CTE exp_format_columns_vars
-- Expression EXP_FORMAT_COLUMNS -> CTE exp_format_columns
-- Final target column order -> CTE final

{{
    config(
        materialized='incremental',
        incremental_strategy='append'
    )
}}

WITH
-- Source qualifier sq_stg1_acctcommonloan_opndta: source filter stays on the read, and only the qualifier ports are projected.
sq_stg1_acctcommonloan_opndta AS (
    SELECT
        ETL_LOAD_DATE,
        AS_OF_DATE,
        CLIENT_NBR,
        ACCOUNT,
        MAJOR_TYPE,
        MINOR_TYPE,
        MAJOR_DESCRIPTION,
        ACCOUNT_STATUS,
        BRANCH,
        BANK,
        MATURITY_DATE,
        TERM,
        CONTRACT_DATE,
        ORG_NBR,
        PERSNBR,
        BALANCE,
        CALCTYPCD,
        COMPOUNDCALPERCD,
        DAYSMETHCD,
        INTMETHCD,
        INTMINCALCBALTYPCD,
        RATETYPCD,
        INT_BASE,
        INTMINBALAMT,
        OWNER_NAME,
        OWNER_SORT_NAME,
        OWNER_TAX_ID,
        ADDRESS,
        ADDRESS_2,
        CITY,
        STATE,
        ZIP,
        ZIP_SUFFIX,
        CTRYCD,
        PERS_NBR,
        DATE_OF_BIRTH,
        DATE_OF_DEATH,
        SIC_CODE,
        OWNER_BAL,
        EDUCLEVDESC,
        INCOMELEVLOW,
        INCOMELEVHIGH,
        OCCPTNDESC,
        CRDESC,
        NBRDEPND,
        MINOR_DESCRIPTION,
        TITLEYN,
        TAXOWNERYN,
        NONTAXOWNERYN,
        MAILTYPCD,
        MAILADDRUSECD,
        INT_RATE,
        CURR_DT,
        WRN_IND,
        MNGMT_HOLD_IND,
        ACCOUNTLOAN,
        PURPOSE_CODE,
        LNQUALITYCD,
        FDICCATCD,
        FHLBCATCD,
        PMTMETHCD,
        OCCLOANCATCD,
        OTSLOANCATCD,
        DATE1STPMTDUE,
        GRACEDAYS,
        NEXTDUEDATE,
        NEXTPMTCHANGEDATE,
        DEMANDYN,
        RESTRUCTUREDYN,
        CREDITREPORTTYPCD,
        NOTREYN,
        ESCCOMPMTH,
        LOANSOURCECD,
        BALLOONYN,
        LOANLOSSCATCD,
        TOTALPCTSOLD,
        INVRCONFORMYN,
        RISKRATINGCD,
        BILLADVANCEYN,
        RATECHANGERECALCPMTYN,
        LOANAGENCYCD,
        CURRDUEDATE,
        SLPCD,
        CRACATCD,
        LASTREVIEWDATE,
        MARGINFIXED,
        MARGINPCT,
        MAXRATECHANGEUP,
        MINRATECHANGEUP,
        MININTRATE,
        MAXINTRATE,
        CAPITALIZEINTYN,
        AMORTTERM,
        RATECHANGERNDMETHCD,
        PMTCHANGERNDMETHCD,
        MINRATECHANGEDOWN,
        MAXRATECHANGEDOWN,
        NEGAMORTALLOWEDYN,
        ADJUSTTERMYN,
        PMTCHANGECALPERCD,
        ORIG_BAL,
        ORIG_PERSON,
        INT_RT,
        LAST_ACTIVE_DT,
        CREDITLIMIT,
        CONTRACT_AMT,
        PMI,
        AMT_DISB,
        ANNUAL_NEXTEARNDT,
        DEFCOST_NEXTEARNDT,
        DEFFEE_NEXTEARNDT,
        ESCROW_BALANCE,
        LIP_BALANCE,
        LATE_CHARGE_DUE,
        ESC_INT_RATE,
        CREDIT_LIMIT_AMT,
        ORIGIN_INT_RATE,
        TOTAL_PI,
        YTD_INTEREST,
        YTD_LATE30,
        YTD_LATE60,
        YTD_LATE90,
        YTD_LATE120PLUS,
        YTD_LATE_CHARGE_PAID,
        DEF_COST_REM,
        DEF_COST_UNEARNED,
        DEF_COST_RATE,
        DEF_FEE_REM,
        DEF_FEE_UNEARNED,
        DEF_FEE_RATE,
        PI_PAYMENT,
        ESCR_PAYMENT,
        AVAILABLE_BAL,
        LAST_DISB_DATE,
        BRANCHNAME,
        ORIG_DT,
        NEXTRATECHANGE,
        RATECHANGECALPERCD,
        CALCSCHEDNAME,
        PMTCALPERIODCD,
        OWNDESC,
        EFFDATE,
        CLOSED_DT,
        ACTIVE_DT,
        CALCSCHEDNBR,
        LOAN_ACCR_INT_AMT,
        LOAN_ACCR_EFF_DT,
        DEALER_RT,
        BANK_RT,
        ESC_COMPUTATION_MTH_NBR,
        ESC_CUSHION_MTH_NBR,
        DEALER_ORIG_BAL_AMT,
        DEALER_CUR_BAL_AMT,
        UNAPPLIED_BAL_AMT,
        LAST_ANALYSIS_DT,
        NEXT_ANALYSIS_DT,
        OWNER_TAX_ID_NUMERIC,
        ADDR_LINE_1_ACCT,
        ADDR_LINE_2_ACCT,
        CITY_ACCT,
        STATE_ACCT,
        ZIP_ACCT,
        CTRYCD_ACCT,
        CREDIT_LIMIT_INACTIVE_DT,
        RISK_RATING_CD,
        RISK_RATING_DESC,
        BAL_DUE_PMT_TYP_CD,
        INT_PMT_TYP_CD,
        ESC_PMT_TYP_CD,
        BAL_DUE_PMT_PCT,
        INT_PMT_PCT,
        ACCT_INT_ESC_CYCLE_CD,
        ACCT_LN_REC_GEN_CYCLE_CD,
        FHLB_PLEDGED_FLG,
        REVOLVING_FLG,
        RATE_CHANGE_LEAD_DAYS_NBR,
        RATE_CHANGE_METHOD_CD,
        RATE_CHANGE_METHOD_DESC,
        YTD_AVGBALAMT,
        QTD_AVGBALAMT,
        MTD_AVGBALAMT,
        CHARGE_OFF_DT,
        NON_ACCRUAL_DT,
        UNAPPLIED_BAL_SL_AMT,
        CURR_BAL_SL_AMT,
        ESCROW_BAL_SL_AMT,
        DLR_UNAMORT_RES_BAL_AMT,
        CHG_OFF_BAL_AMT,
        ESCROW_INT_BAL_AMT,
        DLR_NOTE_INT_BAL_AMT,
        ACC_DEATH_INS_BAL_AMT,
        ACC_HEALTH_INS_BAL_AMT,
        JOINT_LIFE_INS_BAL_AMT,
        SINGLE_LIFE_INS_BAL_AMT,
        SINGLE_LIFE_OPT_INS_BAL_AMT,
        NON_ACCRUED_INT_AMT,
        NDUE_PYMT_PERIOD_CD,
        NINT_PYMT_PERIOD_CD,
        ORIG_DEALER_RATE,
        RPT1098_FLG,
        CALL_DT,
        DATE_REVIEWED,
        LN_RET_CK_CHG_BAL_AMT,
        FDIC_CAT_DESC,
        PURP_DESC,
        RATE_CHG_RND_METH_CD,
        RATE_CHG_RND_METH_DESC,
        PMT_CHG_RND_METH_CD,
        PMT_CHG_RND_METH_DESC,
        DEF_COST_EFF_EARN_DT,
        DEF_FEE_EFF_EARN_DT,
        CLOSE_REASON_CD,
        CLOSE_REASON_DESC,
        DEF_PAYROLL_COST_RT,
        DEF_PAYROLL_UNEARNED,
        DEF_PAYROLL_REM,
        LAST_ADVANCE_DT,
        LAST_ADVANCE_AMT,
        LAST_PYMT_DT,
        LAST_PYMT_AMT,
        LAST_INT_PAID_DT,
        CREDIT_LIMIT_EFFECTIVE_DT,
        RVW_CALC_PERIOD_CD,
        RVW_ADD_DT,
        RVW_PERS_NBR,
        RVW_PERS_FULL_NAME,
        SIC_CD,
        SIC_CD_DESC,
        SIC_SUB_CD,
        SIC_SUB_CD_DESC,
        NAICS_INDUSTRY_CD,
        NAICS_INDUSTRY_DESC,
        NAICS_SUBGROUP_CD,
        NAICS_SUBGROUP_DESC,
        NAICS_GROUP_CD,
        NAICS_GROUP_DESC,
        NAICS_SUBSECTOR_CD,
        NAICS_SUBSECTOR_DESC,
        NAICS_SECTOR_CD,
        NAICS_SECTOR_DESC,
        CREDITREPORTCOMPLCONDCD,
        CREDITREPORTCOMPLCONDDESC,
        CREDITREPORTCONSINFOCD,
        CREDITREPORTCONSINFODESC,
        CREDIT_SCORE_NBR,
        CREDIT_SCORE_DT,
        PART_TOT_BAL_AMT,
        PART_TOT_PCT_SOLD,
        INT_RT_INACTIVE_DT,
        SHADOW_ACCTNG_YN,
        SHADOW_ACCTNG_START_DT,
        SHADOW_ACCTNG_END_DT,
        COUPON_BILL_THRU_DT,
        PYMT_CHNG_LEAD_DAYS_NBR,
        DELQ_RT_YN,
        DELQ_PEND_RT,
        DELQ_PEND_RT_POST_DT,
        MEMBER_AGREE_NBR,
        TEASER_RT_YN,
        NTL_CR_UNION_AGENCY_CAT_CD,
        ACCT_DESC,
        ADDR_FORMAT_CD,
        PREV_INT_RT,
        FHLB_COLLATERAL_TYP_CD,
        FHLB_COLLATERAL_TYP_DESC,
        FHLB_COLLATERAL_CLASS_CD,
        FHLB_COLLATERAL_CLASS_DESC,
        FHLB_INDEX_CD,
        FHLB_INDEX_DESC,
        FHLB_RATE_CAP_CD,
        FHLB_RATE_CAP_DESC,
        FHLB_FREQ_RATE_ADJ_CD,
        FHLB_FREQ_RATE_ADJ_DESC,
        FHLB_1ST_RATE_ADJ_CD,
        FHLB_1ST_RATE_ADJ_DESC,
        PROFIT_VALUE_AMT,
        INT_PD_TO_PRIN_BAL_AMT,
        PART_ACCR_INT_BAL_AMT,
        TOT_NET_REC_DUE_AMT,
        LN_OFF_NBR,
        LN_OFF_NAME,
        ORIG_TERM,
        CREDIT_RPT_STAT_CD,
        CREDIT_RPT_STAT_DESC,
        RPT_PTS_1098_YN,
        TAX_OWNER_HOME_PH_NBR,
        TAX_OWNER_BUS_PH_NBR,
        MTD_FDIC_AVGBALAMT,
        QTD_FDIC_AVGBALAMT,
        YTD_FDIC_AVGBALAMT,
        ANTICIPATED_PO_DT,
        TIMES_RENEWED_CNT,
        LAST_RENEWAL_DT,
        RATE_INDEX_DT,
        CREDIT_RPT_COMMENT_CD,
        CREDIT_RPT_COMMENT_DESC,
        CHP_13_PLN_BAL_AMT,
        CHP_13_PLN_CONFIRM_DT,
        CHP_13_PLN_CMPLTE_DT,
        CHP_13_PLN_CMPLTE_PY_IND_YN,
        CHP_13_PLN_PYMT_AMT,
        FRCL_COMPLTE_DT,
        FRCL_START_DT,
        LTD_LATE_CHARGE_PAID,
        LTD_TIMES_PAST_DUE_CNT,
        ACCT_OFF_NBR,
        ACCT_OFF_NAME,
        NON_BANK_AI_AMT,
        LAST_RENEW_AMT,
        LAST_TRANSACTION_DT,
        ORIG_TERM_IN_MTHS,
        CURR_TERM_IN_MTHS,
        PROP_NBR_1,
        PROP_NBR_2,
        PROP_NBR_3,
        MTD_INT_AMT,
        PASSBOOK_YN,
        MAIL_TYP_CD_DESC,
        LOAN_LIMIT_YN,
        LOAN_ACCRUAL_BAL_AMT,
        DLY_LOAN_ACCRUAL_AMT,
        FRBR_PRIN_BAL_AMT,
        CONVERTED_DT,
        ESCHEATMENT_YN,
        REF_PRIOR_ACCTNBR,
        REF_AMT,
        ESCHEATMENT_DT,
        SOURCE_SYSTEM_NAME
    FROM {{ source('brz', 'stg1_acctcommonloan_opndta') }}
    WHERE ACCOUNT_STATUS NOT IN ('ORIG','APPR') and MAJOR_TYPE IN ('MTG')
AND ETL_LOAD_DATE = 
(SELECT MAX(ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctcommonloan_opndta') }}
  WHERE AS_OF_DATE = TO_DATE({{ SESSION_AS_OF_DATE() }}, 'MM/DD/YYYY') )
),

lkp_stg1_acctgroupview_opndta AS (
    SELECT
        ACCOUNT_NUMBER,
        INVR_EXTERNAL_ACCOUNT
    FROM {{ source('brz', 'stg1_acctgroupview_opndta') }}
    WHERE {{ source('brz', 'stg1_acctgroupview_opndta') }}.ETL_LOAD_DATE = (SELECT MAX(ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctgroupview_opndta') }})
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCOUNT_NUMBER ORDER BY ACCOUNT_NUMBER) = 1
),

lkp_stg1_acctuserdefined_armc AS (
    -- Lookup userfieldcd = 'ARMC' on the latest STG1_ACCTUSERDEFINED_OPNDTA load.
    {{ lkp_acctuserdefined(['ACCTNBR', 'VALUE'], 'ARMC') }}
),

lkp_dim_date AS (
    SELECT
        CALENDAR_DATE,
        DIM_DATE_ID
    FROM {{ source('dimdw', 'dim_date') }}
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY CALENDAR_DATE ORDER BY CALENDAR_DATE) = 1
),

lkp_stg1_acctuserdefined_mers_nbr AS (
    -- Lookup userfieldcd = 'MERS' on the latest STG1_ACCTUSERDEFINED_OPNDTA load.
    {{ lkp_acctuserdefined(['ACCTNBR', 'VALUE'], 'MERS') }}
),

lkp_stg1_acctuserdefined_mfrs AS (
    -- Lookup userfieldcd = 'MFRS' on the latest STG1_ACCTUSERDEFINED_OPNDTA load.
    {{ lkp_acctuserdefined(['ACCTNBR', 'VALUE'], 'MFRS') }}
),

lkp_dim_account AS (
    SELECT
        ACCOUNT_NUMBER,
        DIM_ACCOUNT_ID
    FROM {{ ref('dim_account') }}
    WHERE SOURCE_SYSTEM_NAME = 'FISERVOD' AND BANK_ABBR_NAME = 'NYCB' AND ACCOUNT_TYPE_CODE = 'MTG'
    {% if (var('scd_type', 1) | int) == 2 %}
    AND {{ session_as_of_date(active=true) }}
    {% endif %}
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCOUNT_NUMBER ORDER BY ACCOUNT_NUMBER) = 1
),

-- Connected lookups are left-joined to the source qualifier.
sq_joined AS (
    SELECT
        sq_stg1_acctcommonloan_opndta.*,
        lkp_stg1_acctgroupview_opndta.INVR_EXTERNAL_ACCOUNT AS LKP_STG1_ACCTGROUPVIEW_OPNDTA__INVR_EXTERNAL_ACCOUNT,
        lkp_stg1_acctuserdefined_armc.VALUE AS LKP_STG1_ACCTUSERDEFINED_ARMC__VALUE,
        lkp_stg1_acctuserdefined_mers_nbr.VALUE AS LKP_STG1_ACCTUSERDEFINED_MERS_NBR__VALUE,
        lkp_stg1_acctuserdefined_mfrs.VALUE AS LKP_STG1_ACCTUSERDEFINED_MFRS__VALUE
    FROM sq_stg1_acctcommonloan_opndta
    LEFT JOIN lkp_stg1_acctgroupview_opndta ON lkp_stg1_acctgroupview_opndta.ACCOUNT_NUMBER = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_armc ON lkp_stg1_acctuserdefined_armc.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_mers_nbr ON lkp_stg1_acctuserdefined_mers_nbr.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_mfrs ON lkp_stg1_acctuserdefined_mfrs.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
),

exp_format_for_lookup AS (
    SELECT
        sq_joined.*,
        sq_joined.ACCOUNT AS ACCOUNT,
        TO_VARCHAR(sq_joined.ACCOUNT) AS O_ACCOUNT_NUMBER
    FROM sq_joined
),

lkp_joined AS (
    SELECT
        exp_format_for_lookup.*,
        exp_format_for_lookup.LKP_DIM_DATE__DIM_DATE_ID AS LKP_DIM_DATE__DIM_DATE_ID,
        lkp_dim_account.DIM_ACCOUNT_ID AS LKP_DIM_ACCOUNT__DIM_ACCOUNT_ID
    FROM exp_format_for_lookup
    LEFT JOIN lkp_dim_date ON lkp_dim_date.CALENDAR_DATE = exp_format_for_lookup.AS_OF_DATE
    LEFT JOIN lkp_dim_account ON lkp_dim_account.ACCOUNT_NUMBER = exp_format_for_lookup.O_ACCOUNT_NUMBER
),

exp_format_columns_vars AS (
    SELECT
        lkp_joined.*,
        lkp_joined.LKP_STG1_ACCTUSERDEFINED_ARMC__VALUE AS V_ARM_CONTRACT_NBR
    FROM lkp_joined
),

exp_format_columns AS (
    SELECT
        exp_format_columns_vars.*,
        exp_format_columns_vars.AS_OF_DATE AS AS_OF_DATE,
        exp_format_columns_vars.LKP_DIM_DATE__DIM_DATE_ID AS DIM_AS_OF_DATE_V_ID,
        exp_format_columns_vars.LKP_DIM_ACCOUNT__DIM_ACCOUNT_ID AS DIM_DLY_RES_MTG_LN_ACCT_ID,
        exp_format_columns_vars.ACCOUNT AS ACCOUNT,
        TO_VARCHAR(exp_format_columns_vars.ACCOUNT) AS O_ACCOUNT_NUMBER,
        exp_format_columns_vars.MAJOR_DESCRIPTION AS MAJOR_DESCRIPTION,
        'NYCB' AS O_BANK_ABBR_NAME,
        exp_format_columns_vars.MAJOR_TYPE AS MAJOR_TYPE,
        exp_format_columns_vars.CALCSCHEDNBR AS CALCSCHEDNBR,
        exp_format_columns_vars.CALCSCHEDNAME AS CALCSCHEDNAME,
        exp_format_columns_vars.LKP_STG1_ACCTUSERDEFINED_ARMC__VALUE AS VALUE,
        exp_format_columns_vars.V_ARM_CONTRACT_NBR AS O_ARM_CONTRACT_NBR,
        exp_format_columns_vars.RATETYPCD AS RATETYPCD,
        exp_format_columns_vars.RATECHANGECALPERCD AS RATECHANGECALPERCD,
        exp_format_columns_vars.RATECHANGERNDMETHCD AS RATECHANGERNDMETHCD,
        exp_format_columns_vars.RATE_CHG_RND_METH_DESC AS RATE_CHG_RND_METH_DESC,
        exp_format_columns_vars.LKP_STG1_ACCTUSERDEFINED_MERS_NBR__VALUE AS MERS_NBR,
        exp_format_columns_vars.LKP_STG1_ACCTUSERDEFINED_MFRS__VALUE AS MONTHS_TO_FIRST_RESET,
        exp_format_columns_vars.MAILTYPCD AS MAILTYPCD,
        CASE exp_format_columns_vars.LKP_STG1_ACCTUSERDEFINED_ARMC__VALUE WHEN '120211' THEN 'PORTFOLIO JUMBO 10/1 LIBOR ARM' WHEN '120212' THEN 'PORTFOLIO JUMBO 10/1 LIBOR ARM' WHEN '122100' THEN 'STANDARD 1 YEAR TREASURY ARM' WHEN '362300' THEN 'STANDARD 3/3 TREASURY ARM' WHEN '602001' THEN 'PORTFOLIO JUMBO 5/1 LIBOR ARM' WHEN '602005' THEN 'PORTFOLIO JUMBO 5/1 LIBOR ARM' WHEN '842001' THEN 'PORTFOLIO JUMBO 7/1 LIBOR ARM' WHEN '842003' THEN 'PORTFOLIO JUMBO 7/1 LIBOR ARM' END AS PROGRAM_DESC,
        {{ SESSION_START_TIME() }} AS CREATE_DATE,
        'FISERVOD' AS SOURCE_SYSTEM_NAME,
        exp_format_columns_vars.LKP_STG1_ACCTGROUPVIEW_OPNDTA__INVR_EXTERNAL_ACCOUNT AS INVESTOR_EXTERNAL_ACCT
    FROM exp_format_columns_vars
),

-- Target column order from the Informatica target definition.
final AS (
    SELECT
        exp_format_columns.DIM_AS_OF_DATE_V_ID AS DIM_AS_OF_DATE_V_ID,
        exp_format_columns.DIM_DLY_RES_MTG_LN_ACCT_ID AS DIM_DLY_RES_MTG_LN_ACCT_ID,
        exp_format_columns.O_ACCOUNT_NUMBER AS ACCOUNT_NUMBER,
        exp_format_columns.MAJOR_DESCRIPTION AS ACCOUNT_TYPE_DESC,
        exp_format_columns.O_BANK_ABBR_NAME AS BANK_ABBR_NAME,
        exp_format_columns.O_BANK_ABBR_NAME AS ORIGINAL_BANK_ABBR_NAME,
        exp_format_columns.MAJOR_TYPE AS ACCOUNT_TYPE_CODE,
        exp_format_columns.CALCSCHEDNBR AS ARM_RESET_INDEX_CD,
        exp_format_columns.CALCSCHEDNAME AS ARM_RESET_INDEX_DESC,
        exp_format_columns.O_ARM_CONTRACT_NBR AS ARM_CONTRACT_NBR,
        exp_format_columns.RATETYPCD AS VARIABLE_RATE_CD,
        exp_format_columns.RATECHANGECALPERCD AS RATE_RESET_FREQUENCY_CD,
        exp_format_columns.RATECHANGERNDMETHCD AS RATE_INDEX_ROUNDING_FACTOR_CD,
        exp_format_columns.RATE_CHG_RND_METH_DESC AS RATE_INDEX_RNDING_FACTOR_DESC,
        exp_format_columns.MERS_NBR AS MERS_NUMBER,
        exp_format_columns.MONTHS_TO_FIRST_RESET AS MONTHS_TO_FIRST_RESET,
        exp_format_columns.MAILTYPCD AS MAIL_TYPE_CD,
        exp_format_columns.PROGRAM_DESC AS PROGRAM_DESC,
        exp_format_columns.CREATE_DATE AS CREATE_DATE,
        exp_format_columns.SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME,
        exp_format_columns.INVESTOR_EXTERNAL_ACCT AS INVESTOR_EXTERNAL_ACCT
    FROM exp_format_columns
)


SELECT * FROM final
