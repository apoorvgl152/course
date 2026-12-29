-- Mapping: m_INSERT_STG2_DIM_CONSUMER_LOAN_ACCT
-- Target: STG2_DIM_CONSUMER_LOAN_ACCT
-- Source STG1_ACCTCOMMONLOAN_OPNDTA -> CTE stg1_acctcommonloan_opndta
-- Source Qualifier SQ_STG1_ACCTCOMMONLOAN_OPNDTA -> CTE sq_stg1_acctcommonloan_opndta
-- Lookup LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD -> CTE lkp_stg1_acctwarnings_opndta_covid_mod
-- Lookup LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN -> CTE lkp_stg1_acctwarnings_opndta_covid_relief_ln
-- Lookup LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD -> CTE lkp_stg1_acctwarnings_opndta_covid_int_mod
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_POLI_SUB -> CTE lkp_stg1_acctuserdefined_opndta_poli_sub
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_FOREIGN_DOM -> CTE lkp_stg1_acctuserdefined_opndta_foreign_dom
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_CAP_IMPROV -> CTE lkp_stg1_acctuserdefined_opndta_cap_improv
-- Lookup LKP_STG1_ACCTRATEHIST_OPNDTA -> CTE lkp_stg1_acctratehist_opndta
-- Lookup LKP_STG1_ACCTPMTHIST_OPNDTA_SCHED_FREQ -> CTE lkp_stg1_acctpmthist_opndta_sched_freq
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_ONE_PLAN -> CTE lkp_stg1_acctlnrepplnoptint_opndta_one_plan
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_DUP_PLANS -> CTE lkp_stg1_acctlnrepplnoptint_opndta_dup_plans
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWO_PLANS -> CTE lkp_stg1_acctlnrepplnoptint_opndta_two_plans
-- Lookup LKP_STG1_ACCTPMTHIST_OPNDTA -> CTE lkp_stg1_acctpmthist_opndta
-- Lookup LKP_STG1_PMTTYP_OPNDTA -> CTE lkp_stg1_pmttyp_opndta
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR -> CTE lkp_stg1_acctlnrepplnoptint_opndta_price_var
-- Lookup LKP_STG1_CALCSCHED_OPNDTA_ONEPLAN -> CTE lkp_stg1_calcsched_opndta_oneplan
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN -> CTE lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_PLAN_FIX -> CTE lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2 -> CTE lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1 -> CTE lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1
-- Lookup join LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_POLI_SUB LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_FOREIGN_DOM LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_CAP_IMPROV LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTRATEHIST_OPNDTA LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_ONE_PLAN LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_DUP_PLANS LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWO_PLANS LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTPMTHIST_OPNDTA LEFT JOIN in CTE sq_joined
-- Expression EXP_PRE_LOOKUP variables -> CTE exp_pre_lookup_vars
-- Expression EXP_PRE_LOOKUP -> CTE exp_pre_lookup
-- Mapplet lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR -> CTE mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_var
-- Mapplet lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN -> CTE mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan
-- Mapplet lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_PLAN_FIX -> CTE mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix
-- Mapplet lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1 -> CTE mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1
-- Mapplet lookup LKP_STG1_CALCSCHED_OPNDTA_ONEPLAN -> CTE mpl_lkp_stg1_calcsched_opndta_oneplan
-- Mapplet lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2 -> CTE mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2
-- Mapplet expression EXPTRANS variables -> CTE mpl_exptrans_vars
-- Mapplet expression EXPTRANS -> CTE mpl_exptrans
-- Mapplet expression EXP_FORMAT_LOOKUPS -> CTE mpl_exp_format_lookups
-- Expression EXP_FORMAT_COLUMNS -> CTE exp_format_columns
-- Final target column order -> CTE final

{{
    config(
        materialized='table'
    )
}}

WITH
stg1_acctcommonloan_opndta AS (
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
    WHERE ACCOUNT_STATUS NOT IN ('ORIG','APPR') 
and MAJOR_TYPE IN ('CNS')
AND ETL_LOAD_DATE = (SELECT MAX(ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctcommonloan_opndta') }}  WHERE AS_OF_DATE = TO_DATE({{ SESSION_AS_OF_DATE() }}, 'MM/DD/YYYY') )
),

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
    FROM stg1_acctcommonloan_opndta
),

lkp_stg1_acctwarnings_opndta_covid_mod AS (
    SELECT
        ACCTNBR,
        EFFDATE,
        INACTIVEDATE,
        WRNFLAGCD
    FROM {{ source('brz', 'stg1_acctwarnings_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctwarnings_opndta') }})
AND WRNFLAGCD = 'COV2'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctwarnings_opndta_covid_relief_ln AS (
    SELECT
        ACCTNBR,
        EFFDATE,
        INACTIVEDATE,
        WRNFLAGCD
    FROM {{ source('brz', 'stg1_acctwarnings_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctwarnings_opndta') }})
AND WRNFLAGCD = 'COVD'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctwarnings_opndta_covid_int_mod AS (
    SELECT
        ACCTNBR,
        EFFDATE,
        INACTIVEDATE,
        WRNFLAGCD
    FROM {{ source('brz', 'stg1_acctwarnings_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctwarnings_opndta') }})
AND WRNFLAGCD = 'CMIO'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_poli_sub AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'LTPS'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_foreign_dom AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'LTFD'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_cap_improv AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'CIMP'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctratehist_opndta AS (
    SELECT * FROM (
        SELECT EFFDATE AS EFFDATE,
                 INTRATE AS INTRATE,
                 INACTIVEDATE   AS INACTIVEDATE,
                 ACCTNBR          AS ACCTNBR
            FROM {{ source('brz', 'stg1_acctratehist_opndta') }}
           WHERE     INACTIVEDATE IS NULL
                 AND ETL_LOAD_DATE =
                     (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctratehist_opndta') }})
        GROUP BY ACCTNBR,
                 EFFDATE,
                 INTRATE,
                 INACTIVEDATE
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctpmthist_opndta_sched_freq AS (
    SELECT * FROM (
        select  b.pmtcalperiodcd as pmtcalperiodcd, b.acctnbr as acctnbr, b.pmttypcd as pmttypcd , b.effdate as effdate
        from  {{ source('brz', 'stg1_acctpmthist_opndta') }} b
        where  b.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctpmthist_opndta') }})
        and b.inactivedate is null
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR, PMTTYPCD ORDER BY ACCTNBR, PMTTYPCD) = 1
),

lkp_stg1_acctlnrepplnoptint_opndta_one_plan AS (
    SELECT * FROM (
        select count(*) as one_plan, a.acctnbr as acctnbr
        from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }} a, {{ source('brz', 'stg1_calcsched_opndta') }} b
        where a.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }})
        and b.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_calcsched_opndta') }})
        and b.calcschednbr = a.calcschednbr
        and b.calcschedpurpcd = 'INT'
        and b.calcschedcatcd = 'LOAN'
        group by  a.acctnbr
        having count(*) = 1
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctlnrepplnoptint_opndta_dup_plans AS (
    SELECT * FROM (
        select a.calcschednbr as calcschednbr, count(*) as dup_plans, a.acctnbr as acctnbr
        from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }} a, {{ source('brz', 'stg1_calcsched_opndta') }} b
        where a.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }})
        and b.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_calcsched_opndta') }})
        and b.calcschednbr = a.calcschednbr
        and b.calcschedpurpcd = 'INT'
        and b.calcschedcatcd = 'LOAN'
        group by a.acctnbr,   a.calcschednbr
        having count(*)  > 1
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctlnrepplnoptint_opndta_two_plans AS (
    SELECT * FROM (
        select count(distinct a.calcschednbr) as two_plans, a.acctnbr as acctnbr
        from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }} a, {{ source('brz', 'stg1_calcsched_opndta') }} b
        where a.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }})
        and b.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_calcsched_opndta') }})
        and b.calcschednbr = a.calcschednbr
        and b.calcschedpurpcd = 'INT'
        and b.calcschedcatcd = 'LOAN'
        group by a.acctnbr
        having count(*)  > 1
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctpmthist_opndta AS (
    SELECT * FROM (
        SELECT ACCTNBR  AS ACCTNBR,
                 EFFDATE AS EFFDATE,
                 PMTAMT AS PMTAMT,
                 INACTIVEDATE    AS INACTIVEDATE
            FROM {{ source('brz', 'stg1_acctpmthist_opndta') }}
           WHERE     INACTIVEDATE IS NULL
                 AND ETL_LOAD_DATE =
                     (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctpmthist_opndta') }})
        GROUP BY ACCTNBR,
                 EFFDATE,
                 PMTAMT,
                 INACTIVEDATE
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_pmttyp_opndta AS (
    SELECT
        PMTTYPCD,
        PMTTYPDESC
    FROM {{ source('brz', 'stg1_pmttyp_opndta') }}
    WHERE ETL_LOAD_DATE =(SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_pmttyp_opndta') }})
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY PMTTYPCD ORDER BY PMTTYPCD) = 1
),

lkp_stg1_acctlnrepplnoptint_opndta_price_var AS (
    SELECT * FROM (
        select a.repricplanoptnbr as repricplanoptnbr, a.calcschednbr as calcschednbr, 
        a.marginfixed as marginfixed, a.ratechangecalpercd as ratechangecalpercd, 
         b.calcschedname  as calcschedname,a.acctnbr as acctnbr 
        from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }} a, {{ source('brz', 'stg1_calcsched_opndta') }} b
        where a.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }})
        and b.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_calcsched_opndta') }})
        and b.calcschednbr = a.calcschednbr
        and b.calcschedpurpcd = 'INT'
        and b.calcschedcatcd = 'LOAN'
        and a.ratetypcd = 'VAR'
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_calcsched_opndta_oneplan AS (
    SELECT
        CALCSCHEDNBR,
        CALCSCHEDNAME
    FROM {{ source('brz', 'stg1_calcsched_opndta') }}
    WHERE ETL_LOAD_DATE =(SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_calcsched_opndta') }})
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY CALCSCHEDNBR ORDER BY CALCSCHEDNBR) = 1
),

lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan AS (
    SELECT * FROM (
        select a.repricplanoptnbr as repricplanoptnbr, a.calcschednbr as calcschednbr, 
        a.marginfixed as marginfixed, 
        a.ratechangecalpercd as ratechangecalpercd, 
        b.calcschedname           as calcschedname,
        a.acctnbr as acctnbr
        from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }} a, {{ source('brz', 'stg1_calcsched_opndta') }} b
        where a.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }})
        and b.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_calcsched_opndta') }})
        and b.calcschednbr = a.calcschednbr
        and b.calcschedpurpcd = 'INT'
        and b.calcschedcatcd = 'LOAN'
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix AS (
    SELECT * FROM (
        select a.repricplanoptnbr as repricplanoptnbr, a.calcschednbr as calcschednbr, a.marginfixed as marginfixed, a.ratechangecalpercd as ratechangecalpercd, a.acctnbr as acctnbr 
        from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }} a, {{ source('brz', 'stg1_calcsched_opndta') }} b
        where a.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }})
        and b.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_calcsched_opndta') }})
        and b.calcschednbr = a.calcschednbr
        and b.calcschedpurpcd = 'INT'
        and b.calcschedcatcd = 'LOAN'
        and a.ratetypcd = 'FIX'
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2 AS (
    SELECT * FROM (
        select a.repricplanoptnbr as repricplanoptnbr, a.calcschednbr as calcschednbr, a.marginfixed as marginfixed,
         a.ratechangecalpercd as ratechangecalpercd, b.calcschedname as calcschedname, a.acctnbr as acctnbr 
        from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }} a, {{ source('brz', 'stg1_calcsched_opndta') }} b
        where a.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }})
        and b.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_calcsched_opndta') }})
        and b.calcschednbr = a.calcschednbr
        and b.calcschedpurpcd = 'INT'
        and b.calcschedcatcd = 'LOAN'
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR, CALCSCHEDNBR ORDER BY ACCTNBR, CALCSCHEDNBR) = 1
),

lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1 AS (
    SELECT * FROM (
        select a.repricplanoptnbr as repricplanoptnbr, a.calcschednbr as calcschednbr, a.marginfixed as marginfixed, 
        a.ratechangecalpercd as ratechangecalpercd, b.calcschedname as calcschedname,a.acctnbr as acctnbr 
        from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }} a, {{ source('brz', 'stg1_calcsched_opndta') }} b
        where a.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_acctlnrepplnoptint_opndta') }})
        and b.etl_load_date = (select max(etl_load_date) from {{ source('brz', 'stg1_calcsched_opndta') }})
        and b.calcschednbr = a.calcschednbr
        and b.calcschedpurpcd = 'INT'
        and b.calcschedcatcd = 'LOAN'
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

sq_joined AS (
    SELECT
        sq_stg1_acctcommonloan_opndta.*,
        lkp_stg1_acctwarnings_opndta_covid_mod.EFFDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__EFFDATE,
        lkp_stg1_acctwarnings_opndta_covid_mod.INACTIVEDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__INACTIVEDATE,
        lkp_stg1_acctwarnings_opndta_covid_mod.WRNFLAGCD AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__WRNFLAGCD,
        lkp_stg1_acctwarnings_opndta_covid_relief_ln.EFFDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__EFFDATE,
        lkp_stg1_acctwarnings_opndta_covid_relief_ln.INACTIVEDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__INACTIVEDATE,
        lkp_stg1_acctwarnings_opndta_covid_relief_ln.WRNFLAGCD AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__WRNFLAGCD,
        lkp_stg1_acctwarnings_opndta_covid_int_mod.EFFDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__EFFDATE,
        lkp_stg1_acctwarnings_opndta_covid_int_mod.INACTIVEDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__INACTIVEDATE,
        lkp_stg1_acctwarnings_opndta_covid_int_mod.WRNFLAGCD AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__WRNFLAGCD,
        lkp_stg1_acctuserdefined_opndta_poli_sub.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_POLI_SUB__VALUE,
        lkp_stg1_acctuserdefined_opndta_foreign_dom.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_FOREIGN_DOM__VALUE,
        lkp_stg1_acctuserdefined_opndta_cap_improv.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_CAP_IMPROV__VALUE,
        lkp_stg1_acctratehist_opndta.EFFDATE AS LKP_STG1_ACCTRATEHIST_OPNDTA__EFFDATE,
        lkp_stg1_acctratehist_opndta.INTRATE AS LKP_STG1_ACCTRATEHIST_OPNDTA__INTRATE,
        lkp_stg1_acctlnrepplnoptint_opndta_one_plan.ONE_PLAN AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_ONE_PLAN__ONE_PLAN,
        lkp_stg1_acctlnrepplnoptint_opndta_dup_plans.DUP_PLANS AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_DUP_PLANS__DUP_PLANS,
        lkp_stg1_acctlnrepplnoptint_opndta_two_plans.TWO_PLANS AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWO_PLANS__TWO_PLANS,
        lkp_stg1_acctpmthist_opndta.EFFDATE AS LKP_STG1_ACCTPMTHIST_OPNDTA__EFFDATE,
        lkp_stg1_acctpmthist_opndta.PMTAMT AS LKP_STG1_ACCTPMTHIST_OPNDTA__PMTAMT
    FROM sq_stg1_acctcommonloan_opndta
    LEFT JOIN lkp_stg1_acctwarnings_opndta_covid_mod ON lkp_stg1_acctwarnings_opndta_covid_mod.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctwarnings_opndta_covid_relief_ln ON lkp_stg1_acctwarnings_opndta_covid_relief_ln.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctwarnings_opndta_covid_int_mod ON lkp_stg1_acctwarnings_opndta_covid_int_mod.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_poli_sub ON lkp_stg1_acctuserdefined_opndta_poli_sub.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_foreign_dom ON lkp_stg1_acctuserdefined_opndta_foreign_dom.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_cap_improv ON lkp_stg1_acctuserdefined_opndta_cap_improv.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctratehist_opndta ON lkp_stg1_acctratehist_opndta.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctlnrepplnoptint_opndta_one_plan ON lkp_stg1_acctlnrepplnoptint_opndta_one_plan.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctlnrepplnoptint_opndta_dup_plans ON lkp_stg1_acctlnrepplnoptint_opndta_dup_plans.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctlnrepplnoptint_opndta_two_plans ON lkp_stg1_acctlnrepplnoptint_opndta_two_plans.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctpmthist_opndta ON lkp_stg1_acctpmthist_opndta.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
),

exp_pre_lookup_vars AS (
    SELECT
        sq_joined.*,
        CASE WHEN NOT ((sq_joined.MARGINFIXED IS NULL)) THEN '1' WHEN NOT ((sq_joined.MARGINPCT IS NULL)) THEN '2' ELSE '0' END AS V_PRIME_VARIANCE_CODE
    FROM sq_joined
),

exp_pre_lookup AS (
    SELECT
        exp_pre_lookup_vars.*,
        exp_pre_lookup_vars.ACCOUNT AS ACCOUNT,
        exp_pre_lookup_vars.BAL_DUE_PMT_TYP_CD AS BAL_DUE_PMT_TYP_CD,
        exp_pre_lookup_vars.INT_PMT_TYP_CD AS INT_PMT_TYP_CD,
        CASE WHEN NOT ((exp_pre_lookup_vars.BAL_DUE_PMT_TYP_CD IS NULL)) THEN exp_pre_lookup_vars.BAL_DUE_PMT_TYP_CD ELSE exp_pre_lookup_vars.INT_PMT_TYP_CD END AS O_SCHEDULE_TYPE,
        exp_pre_lookup_vars.MARGINFIXED AS MARGINFIXED,
        exp_pre_lookup_vars.MARGINPCT AS MARGINPCT,
        CASE WHEN NOT ((exp_pre_lookup_vars.MARGINFIXED IS NULL)) THEN exp_pre_lookup_vars.MARGINFIXED ELSE exp_pre_lookup_vars.MARGINPCT END AS O_PRIME_VARIANCE_PCT,
        exp_pre_lookup_vars.V_PRIME_VARIANCE_CODE AS O_PRIME_VARIANCE_CODE,
        CASE exp_pre_lookup_vars.V_PRIME_VARIANCE_CODE WHEN '0' THEN 'NOT APPLICABLE' WHEN '1' THEN 'ADD VARIANCE PCT TO PRIME RATE' WHEN '2' THEN 'USE  VARIANCE PCT AS A PCT OF THE PRIME RATE' ELSE NULL END AS O_PRIME_VARIANCE_DESC
    FROM exp_pre_lookup_vars
),

lkp_joined AS (
    SELECT
        exp_pre_lookup.*,
        lkp_stg1_acctpmthist_opndta_sched_freq.PMTCALPERIODCD AS LKP_STG1_ACCTPMTHIST_OPNDTA_SCHED_FREQ__PMTCALPERIODCD,
        lkp_stg1_pmttyp_opndta.PMTTYPDESC AS LKP_STG1_PMTTYP_OPNDTA__PMTTYPDESC
    FROM exp_pre_lookup
    LEFT JOIN lkp_stg1_acctpmthist_opndta_sched_freq ON lkp_stg1_acctpmthist_opndta_sched_freq.ACCTNBR = exp_pre_lookup.ACCOUNT AND lkp_stg1_acctpmthist_opndta_sched_freq.PMTTYPCD = exp_pre_lookup.O_SCHEDULE_TYPE
    LEFT JOIN lkp_stg1_pmttyp_opndta ON lkp_stg1_pmttyp_opndta.PMTTYPCD = exp_pre_lookup.O_SCHEDULE_TYPE
),

mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_var AS (
    SELECT
        lkp_joined.*,
        lkp_stg1_acctlnrepplnoptint_opndta_price_var.CALCSCHEDNAME AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR__CALCSCHEDNAME,
        lkp_stg1_acctlnrepplnoptint_opndta_price_var.MARGINFIXED AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR__MARGINFIXED,
        lkp_stg1_acctlnrepplnoptint_opndta_price_var.RATECHANGECALPERCD AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR__RATECHANGECALPERCD
    FROM lkp_joined
    LEFT JOIN lkp_stg1_acctlnrepplnoptint_opndta_price_var ON lkp_stg1_acctlnrepplnoptint_opndta_price_var.ACCTNBR = lkp_joined.ACCOUNT
),

mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan AS (
    SELECT
        mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_var.*,
        lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan.CALCSCHEDNAME AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__CALCSCHEDNAME,
        lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan.MARGINFIXED AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__MARGINFIXED,
        lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan.RATECHANGECALPERCD AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__RATECHANGECALPERCD
    FROM mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_var
    LEFT JOIN lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan ON lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan.ACCTNBR = mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_var.ACCOUNT
),

mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix AS (
    SELECT
        mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan.*,
        lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix.MARGINFIXED AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_PLAN_FIX__MARGINFIXED,
        lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix.RATECHANGECALPERCD AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_PLAN_FIX__RATECHANGECALPERCD
    FROM mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan
    LEFT JOIN lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix ON lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix.ACCTNBR = mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan.ACCOUNT
),

mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1 AS (
    SELECT
        mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix.*,
        lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1.CALCSCHEDNAME AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__CALCSCHEDNAME,
        lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1.CALCSCHEDNBR AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__CALCSCHEDNBR,
        mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix.ACCOUNT AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__I_ACCTNBR,
        lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1.MARGINFIXED AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__MARGINFIXED,
        lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1.RATECHANGECALPERCD AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__RATECHANGECALPERCD
    FROM mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix
    LEFT JOIN lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1 ON lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1.ACCTNBR = mpl_lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix.ACCOUNT
),

mpl_lkp_stg1_calcsched_opndta_oneplan AS (
    SELECT
        mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1.*
    FROM mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1
    LEFT JOIN lkp_stg1_calcsched_opndta_oneplan ON lkp_stg1_calcsched_opndta_oneplan.CALCSCHEDNBR = NULL
),

mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2 AS (
    SELECT
        mpl_lkp_stg1_calcsched_opndta_oneplan.*,
        lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.CALCSCHEDNAME AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__CALCSCHEDNAME,
        lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.MARGINFIXED AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__MARGINFIXED,
        lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.RATECHANGECALPERCD AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__RATECHANGECALPERCD
    FROM mpl_lkp_stg1_calcsched_opndta_oneplan
    LEFT JOIN lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2 ON lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.ACCTNBR = mpl_lkp_stg1_calcsched_opndta_oneplan.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__I_ACCTNBR AND lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.CALCSCHEDNBR != mpl_lkp_stg1_calcsched_opndta_oneplan.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__CALCSCHEDNBR
),

mpl_exptrans_vars AS (
    SELECT
        mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.*,
        LTRIM(SUBSTR(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__CALCSCHEDNAME, ((CASE WHEN CHARINDEX('-', mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__CALCSCHEDNAME) = 0 THEN 0 ELSE LENGTH(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__CALCSCHEDNAME) - CHARINDEX('-', REVERSE(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__CALCSCHEDNAME)) + 1 END) + 1)), '0') AS V_ONEPLAN_INDEX_NBR,
        CASE WHEN (CHARINDEX('PRIME', mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__CALCSCHEDNAME) > 1) THEN 'Y' ELSE 'N' END AS V_ONEPLAN_PRIME_IND,
        LTRIM(SUBSTR(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR__CALCSCHEDNAME, ((CASE WHEN CHARINDEX('-', mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR__CALCSCHEDNAME) = 0 THEN 0 ELSE LENGTH(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR__CALCSCHEDNAME) - CHARINDEX('-', REVERSE(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR__CALCSCHEDNAME)) + 1 END) + 1)), '0') AS V_DUP_PLAN_INDEX_NBR,
        mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR__MARGINFIXED AS V_DUPPLAN_PRICE_OPT_PLAN1_MARGIN,
        mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR__RATECHANGECALPERCD AS V_DUPPLAN_PRICE_OPTPLAN1_RTCHG_FREQ_DESC,
        mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_PLAN_FIX__MARGINFIXED AS V_DUPPLAN_PRICE_OPT_PLAN2_MARGIN,
        mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_PLAN_FIX__RATECHANGECALPERCD AS V_DUPPLAN_PRICE_OPTPLAN2_RTCHG_FREQ_DESC,
        LTRIM(SUBSTR(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__CALCSCHEDNAME, ((CASE WHEN CHARINDEX('-', mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__CALCSCHEDNAME) = 0 THEN 0 ELSE LENGTH(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__CALCSCHEDNAME) - CHARINDEX('-', REVERSE(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__CALCSCHEDNAME)) + 1 END) + 1)), '0') AS V_TWO_PLANS_FIRST_INDEX_NBR,
        CASE WHEN (CHARINDEX('PRIME', mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__CALCSCHEDNAME) > 1) THEN 'Y' ELSE 'N' END AS V_TWOPLAN_FIRST_PRIME_IND,
        CASE WHEN (CHARINDEX('PRIME', mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__CALCSCHEDNAME) > 1) THEN 'Y' ELSE 'N' END AS V_TWOPLAN_SCND_PRIME_IND,
        LTRIM(SUBSTR(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__CALCSCHEDNAME, ((CASE WHEN CHARINDEX('-', mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__CALCSCHEDNAME) = 0 THEN 0 ELSE LENGTH(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__CALCSCHEDNAME) - CHARINDEX('-', REVERSE(mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__CALCSCHEDNAME)) + 1 END) + 1)), '0') AS V_TWO_PLANS_SCND_INDEX_NBR
    FROM mpl_lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2
),

mpl_exptrans_vars_2 AS (
    SELECT
        mpl_exptrans_vars.*,
        CASE mpl_exptrans_vars.V_ONEPLAN_PRIME_IND WHEN 'Y' THEN mpl_exptrans_vars.V_ONEPLAN_INDEX_NBR ELSE NULL END AS V_ONEPLAN_PRICE_OPT_PLAN1_INDEX_NBR,
        CASE mpl_exptrans_vars.V_ONEPLAN_PRIME_IND WHEN 'Y' THEN mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__MARGINFIXED ELSE NULL END AS V_ONEPLAN_PRICE_OPT_PLAN1_MARGIN,
        CASE mpl_exptrans_vars.V_ONEPLAN_PRIME_IND WHEN 'Y' THEN mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__RATECHANGECALPERCD ELSE NULL END AS V_ONEPLAN_PRICE_OPTPLAN1_RTCHG_FREQ_DESC,
        CASE mpl_exptrans_vars.V_ONEPLAN_PRIME_IND WHEN 'N' THEN mpl_exptrans_vars.V_ONEPLAN_INDEX_NBR ELSE NULL END AS V_ONEPLAN_PRICE_OPT_PLAN2_INDEX_NBR,
        CASE mpl_exptrans_vars.V_ONEPLAN_PRIME_IND WHEN 'N' THEN mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__MARGINFIXED ELSE NULL END AS V_ONEPLAN_PRICE_OPT_PLAN2_MARGIN,
        CASE mpl_exptrans_vars.V_ONEPLAN_PRIME_IND WHEN 'N' THEN mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN__RATECHANGECALPERCD ELSE NULL END AS V_ONEPLAN_PRICE_OPTPLAN2_RTCHG_FREQ_DESC,
        mpl_exptrans_vars.V_DUP_PLAN_INDEX_NBR AS V_DUPPLAN_PRICE_OPT_PLAN1_INDEX_NBR,
        mpl_exptrans_vars.V_DUP_PLAN_INDEX_NBR AS V_DUPPLAN_PRICE_OPT_PLAN2_INDEX_NBR,
        CASE mpl_exptrans_vars.V_TWOPLAN_FIRST_PRIME_IND WHEN 'Y' THEN mpl_exptrans_vars.V_TWO_PLANS_FIRST_INDEX_NBR ELSE mpl_exptrans_vars.V_TWO_PLANS_SCND_INDEX_NBR END AS V_TWOPLAN_PRICE_OPT_PLAN1_INDEX_NBR,
        CASE mpl_exptrans_vars.V_TWOPLAN_FIRST_PRIME_IND WHEN 'Y' THEN mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__MARGINFIXED ELSE mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__MARGINFIXED END AS V_TWOPLAN_PRICE_OPT_PLAN1_MARGIN,
        CASE mpl_exptrans_vars.V_TWOPLAN_FIRST_PRIME_IND WHEN 'Y' THEN mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__RATECHANGECALPERCD ELSE mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__RATECHANGECALPERCD END AS V_TWOPLAN_PRICE_OPTPLAN1_RTCHG_FREQ_DESC,
        CASE mpl_exptrans_vars.V_TWOPLAN_FIRST_PRIME_IND WHEN 'N' THEN mpl_exptrans_vars.V_TWO_PLANS_FIRST_INDEX_NBR ELSE mpl_exptrans_vars.V_TWO_PLANS_SCND_INDEX_NBR END AS V_TWOPLAN_PRICE_OPT_PLAN2_INDEX_NBR,
        CASE mpl_exptrans_vars.V_TWOPLAN_FIRST_PRIME_IND WHEN 'N' THEN mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__MARGINFIXED ELSE mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__MARGINFIXED END AS V_TWOPLAN_PRICE_OPT_PLAN2_MARGIN,
        CASE mpl_exptrans_vars.V_TWOPLAN_FIRST_PRIME_IND WHEN 'N' THEN mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1__RATECHANGECALPERCD ELSE mpl_exptrans_vars.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2__RATECHANGECALPERCD END AS V_TWOPLAN_PRICE_OPTPLAN2_RTCHG_FREQ_DESC
    FROM mpl_exptrans_vars
),
mpl_exptrans AS (
    SELECT
        mpl_exptrans_vars_2.*,
        CASE WHEN NOT ((mpl_exptrans_vars_2.ONE_PRICEOPT_PLAN IS NULL)) THEN mpl_exptrans_vars_2.V_ONEPLAN_PRICE_OPT_PLAN1_INDEX_NBR ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.DUP_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_DUPPLAN_PRICE_OPT_PLAN1_INDEX_NBR ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.TWO_DIFF_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_TWOPLAN_PRICE_OPT_PLAN1_INDEX_NBR ELSE NULL END END END AS O_PRICE_OPT_PLAN1_INDEX_NBR,
        CASE WHEN NOT ((mpl_exptrans_vars_2.ONE_PRICEOPT_PLAN IS NULL)) THEN mpl_exptrans_vars_2.V_ONEPLAN_PRICE_OPT_PLAN1_MARGIN ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.DUP_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_DUPPLAN_PRICE_OPT_PLAN1_MARGIN ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.TWO_DIFF_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_TWOPLAN_PRICE_OPT_PLAN1_MARGIN ELSE NULL END END END AS O_PRICE_OPT_PLAN1_MARGIN,
        CASE WHEN NOT ((mpl_exptrans_vars_2.ONE_PRICEOPT_PLAN IS NULL)) THEN mpl_exptrans_vars_2.V_ONEPLAN_PRICE_OPTPLAN1_RTCHG_FREQ_DESC ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.DUP_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_DUPPLAN_PRICE_OPTPLAN1_RTCHG_FREQ_DESC ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.TWO_DIFF_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_TWOPLAN_PRICE_OPTPLAN1_RTCHG_FREQ_DESC ELSE NULL END END END AS O_PRICE_OPTPLAN1_RTCHG_FREQ_DESC,
        CASE WHEN NOT ((mpl_exptrans_vars_2.ONE_PRICEOPT_PLAN IS NULL)) THEN mpl_exptrans_vars_2.V_ONEPLAN_PRICE_OPT_PLAN2_INDEX_NBR ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.DUP_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_DUPPLAN_PRICE_OPT_PLAN2_INDEX_NBR ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.TWO_DIFF_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_TWOPLAN_PRICE_OPT_PLAN2_INDEX_NBR ELSE NULL END END END AS O_PRICE_OPT_PLAN2_INDEX_NBR,
        CASE WHEN NOT ((mpl_exptrans_vars_2.ONE_PRICEOPT_PLAN IS NULL)) THEN mpl_exptrans_vars_2.V_ONEPLAN_PRICE_OPT_PLAN2_MARGIN ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.DUP_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_DUPPLAN_PRICE_OPT_PLAN2_MARGIN ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.TWO_DIFF_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_TWOPLAN_PRICE_OPT_PLAN2_MARGIN ELSE NULL END END END AS O_PRICE_OPT_PLAN2_MARGIN,
        CASE WHEN NOT ((mpl_exptrans_vars_2.ONE_PRICEOPT_PLAN IS NULL)) THEN mpl_exptrans_vars_2.V_ONEPLAN_PRICE_OPTPLAN2_RTCHG_FREQ_DESC ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.DUP_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_DUPPLAN_PRICE_OPTPLAN2_RTCHG_FREQ_DESC ELSE CASE WHEN NOT ((mpl_exptrans_vars_2.TWO_DIFF_PRICEOPT_PLANS IS NULL)) THEN mpl_exptrans_vars_2.V_TWOPLAN_PRICE_OPTPLAN2_RTCHG_FREQ_DESC ELSE NULL END END END AS O_PRICE_OPTPLAN2_RTCHG_FREQ_DESC
    FROM mpl_exptrans_vars_2
),

mpl_exp_format_lookups AS (
    SELECT
        mpl_exptrans.*,
        mpl_exptrans.ACCOUNT AS ACCOUNT,
        mpl_exptrans.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_ONE_PLAN__ONE_PLAN AS ONE_PRICEOPT_PLAN,
        mpl_exptrans.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_DUP_PLANS__DUP_PLANS AS DUP_PRICEOPT_PLANS,
        mpl_exptrans.LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWO_PLANS__TWO_PLANS AS TWO_DIFF_PRICEOPT_PLANS
    FROM mpl_exptrans
),

exp_format_columns AS (
    SELECT
        mpl_exp_format_lookups.*,
        mpl_exp_format_lookups.ACCOUNT AS ACCOUNT,
        TO_VARCHAR(mpl_exp_format_lookups.ACCOUNT) AS O_ACCOUNT_NUMBER,
        mpl_exp_format_lookups.MAJOR_DESCRIPTION AS MAJOR_DESCRIPTION,
        mpl_exp_format_lookups.MAJOR_TYPE AS MAJOR_TYPE,
        'NYCB' AS O_BANK_ABBR_NAME,
        'LOAN ' AS APPLSYSTM_CD,
        {{ SESSION_START_TIME() }} AS O_CREATE_LAST_UPD_DATE,
        'FISERVOD' AS O_SOURCE_SYSTEM_NAME,
        mpl_exp_format_lookups.INTMETHCD AS INTMETHCD,
        mpl_exp_format_lookups.INT_BASE AS INT_BASE,
        ((mpl_exp_format_lookups.INTMETHCD || '-') || TO_VARCHAR(mpl_exp_format_lookups.INT_BASE)) AS O_INTEREST_CALC_BASE,
        mpl_exp_format_lookups.LN_OFF_NAME AS LN_OFF_NAME,
        mpl_exp_format_lookups.LKP_STG1_ACCTRATEHIST_OPNDTA__EFFDATE AS O_PENDING_RATE_CHANGE_DATE,
        mpl_exp_format_lookups.LKP_STG1_ACCTRATEHIST_OPNDTA__INTRATE AS O_PENDING_RATE,
        mpl_exp_format_lookups.LKP_STG1_ACCTPMTHIST_OPNDTA__EFFDATE AS O_PENDING_PAYMENT_CHANGE_DATE,
        mpl_exp_format_lookups.LKP_STG1_ACCTPMTHIST_OPNDTA__PMTAMT AS O_PENDING_PAYMENT,
        mpl_exp_format_lookups.LKP_STG1_ACCTPMTHIST_OPNDTA_SCHED_FREQ__PMTCALPERIODCD AS SCHEDULE_FREQUENCY_DESC,
        mpl_exp_format_lookups.O_SCHEDULE_TYPE AS SCHEDULE_TYPE,
        mpl_exp_format_lookups.LKP_STG1_PMTTYP_OPNDTA__PMTTYPDESC AS SCHEDULE_TYPE_DESCRIPTION,
        mpl_exp_format_lookups.O_PRIME_VARIANCE_PCT AS PRIME_VARIANCE_PCT,
        mpl_exp_format_lookups.O_PRIME_VARIANCE_CODE AS PRIME_VARIANCE_CODE,
        mpl_exp_format_lookups.O_PRIME_VARIANCE_DESC AS PRIME_VARIANCE_DESC,
        mpl_exp_format_lookups.RATETYPCD AS VARIABLE_RATE_CODE,
        'NYCB' AS ORIGINAL_BANK_ABBR_NAME,
        mpl_exp_format_lookups.RATE_CHG_RND_METH_DESC AS RATE_INDEX_ROUNDNG_FACTOR_DESC,
        mpl_exp_format_lookups.PRICE_OPT_PLAN1_INDEX_NBR AS PRICE_OPT_PLAN1_INDEX_NBR,
        mpl_exp_format_lookups.PRICE_OPT_PLAN1_MARGIN AS PRICE_OPT_PLAN1_MARGIN,
        mpl_exp_format_lookups.PRICE_OPTPLAN1_RTCHG_FREQ_DESC AS PRICE_OPTPLAN1_RTCHG_FREQ_DESC,
        mpl_exp_format_lookups.PRICE_OPT_PLAN2_INDEX_NBR AS PRICE_OPT_PLAN2_INDEX_NBR,
        mpl_exp_format_lookups.PRICE_OPT_PLAN2_MARGIN AS PRICE_OPT_PLAN2_MARGIN,
        mpl_exp_format_lookups.PRICE_OPTPLAN2_RTCHG_FREQ_DESC AS PRICE_OPTPLAN2_RTCHG_FREQ_DESC,
        mpl_exp_format_lookups.LKP_STG1_ACCTUSERDEFINED_OPNDTA_POLI_SUB__VALUE AS POLITICAL_SUBDIVISION_LOAN_YN,
        mpl_exp_format_lookups.LKP_STG1_ACCTUSERDEFINED_OPNDTA_FOREIGN_DOM__VALUE AS FOREIGN_DOMICILES_LOAN_YN,
        mpl_exp_format_lookups.LKP_STG1_ACCTUSERDEFINED_OPNDTA_CAP_IMPROV__VALUE AS CAPITAL_IMPROVEMENTS_LOAN_YN,
        mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__WRNFLAGCD AS I_COVID19_2ND_MOD_YN,
        CASE WHEN NOT ((mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__WRNFLAGCD IS NULL)) THEN 'Y' ELSE NULL END AS O_COVID19_2ND_MOD_YN,
        mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__EFFDATE AS COVID19_2ND_MOD_EFF_DATE,
        mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__INACTIVEDATE AS COVID19_2ND_MOD_INACTIVE_DATE,
        mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__WRNFLAGCD AS I_COVID19_RELIEF_LN_YN,
        CASE WHEN NOT ((mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__WRNFLAGCD IS NULL)) THEN 'Y' ELSE NULL END AS O_COVID19_RELIEF_LN_YN,
        mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__EFFDATE AS COVID19_RELIEF_LN_EFF_DATE,
        mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__INACTIVEDATE AS COVID19_RELIEF_LN_INACTIVE_DT,
        mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__WRNFLAGCD AS I_COVID19_IO_MOD_YN,
        CASE WHEN NOT ((mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__WRNFLAGCD IS NULL)) THEN 'Y' ELSE NULL END AS O_COVID19_IO_MOD_YN,
        mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__EFFDATE AS COVID19_IO_MOD_EFF_DATE,
        mpl_exp_format_lookups.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__INACTIVEDATE AS COVID19_IO_MOD_INACTIVE_DATE
    FROM mpl_exp_format_lookups
),

final AS (
    SELECT
        exp_format_columns.O_ACCOUNT_NUMBER AS ACCOUNT_NUMBER,
        exp_format_columns.MAJOR_DESCRIPTION AS ACCOUNT_TYPE_DESC,
        exp_format_columns.MAJOR_TYPE AS ACCOUNT_TYPE_CODE,
        exp_format_columns.O_BANK_ABBR_NAME AS BANK_ABBR_NAME,
        exp_format_columns.APPLSYSTM_CD AS APPLSYSTM_CD,
        exp_format_columns.O_CREATE_LAST_UPD_DATE AS CREATE_DATE,
        exp_format_columns.O_CREATE_LAST_UPD_DATE AS LAST_UPDATE_DATE,
        exp_format_columns.O_SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME,
        exp_format_columns.O_INTEREST_CALC_BASE AS INTEREST_CALC_BASE,
        exp_format_columns.LN_OFF_NAME AS AGENT_OFFICER_ID,
        exp_format_columns.O_PENDING_RATE_CHANGE_DATE AS PENDING_RATE_CHANGE_DATE,
        exp_format_columns.O_PENDING_RATE AS PENDING_RATE,
        exp_format_columns.O_PENDING_PAYMENT_CHANGE_DATE AS PENDING_PAYMENT_CHANGE_DATE,
        exp_format_columns.O_PENDING_PAYMENT AS PENDING_PAYMENT,
        exp_format_columns.SCHEDULE_FREQUENCY_DESC AS SCHEDULE_FREQUENCY_DESC,
        exp_format_columns.SCHEDULE_TYPE AS SCHEDULE_TYPE,
        exp_format_columns.SCHEDULE_TYPE_DESCRIPTION AS SCHEDULE_TYPE_DESCRIPTION,
        exp_format_columns.PRIME_VARIANCE_PCT AS PRIME_VARIANCE_PCT,
        exp_format_columns.PRIME_VARIANCE_CODE AS PRIME_VARIANCE_CODE,
        exp_format_columns.PRIME_VARIANCE_DESC AS PRIME_VARIANCE_DESC,
        exp_format_columns.VARIABLE_RATE_CODE AS VARIABLE_RATE_CODE,
        exp_format_columns.PRICE_OPT_PLAN1_INDEX_NBR AS PRICE_OPT_PLAN1_INDEX_NBR,
        exp_format_columns.PRICE_OPT_PLAN1_MARGIN AS PRICE_OPT_PLAN1_MARGIN,
        exp_format_columns.PRICE_OPT_PLAN2_INDEX_NBR AS PRICE_OPT_PLAN2_INDEX_NBR,
        exp_format_columns.PRICE_OPT_PLAN2_MARGIN AS PRICE_OPT_PLAN2_MARGIN,
        exp_format_columns.ORIGINAL_BANK_ABBR_NAME AS ORIGINAL_BANK_ABBR_NAME,
        exp_format_columns.RATE_INDEX_ROUNDNG_FACTOR_DESC AS RATE_INDEX_ROUNDNG_FACTOR_DESC,
        exp_format_columns.PRICE_OPTPLAN1_RTCHG_FREQ_DESC AS PRICE_OPTPLAN1_RTCHG_FREQ_DESC,
        exp_format_columns.PRICE_OPTPLAN2_RTCHG_FREQ_DESC AS PRICE_OPTPLAN2_RTCHG_FREQ_DESC,
        exp_format_columns.POLITICAL_SUBDIVISION_LOAN_YN AS POLITICAL_SUBDIVISION_LOAN_YN,
        exp_format_columns.FOREIGN_DOMICILES_LOAN_YN AS FOREIGN_DOMICILES_LOAN_YN,
        exp_format_columns.CAPITAL_IMPROVEMENTS_LOAN_YN AS CAPITAL_IMPROVEMENTS_LOAN_YN,
        exp_format_columns.O_COVID19_2ND_MOD_YN AS COVID19_2ND_MOD_YN,
        exp_format_columns.COVID19_2ND_MOD_EFF_DATE AS COVID19_2ND_MOD_EFF_DATE,
        exp_format_columns.COVID19_2ND_MOD_INACTIVE_DATE AS COVID19_2ND_MOD_INACTIVE_DATE,
        exp_format_columns.O_COVID19_RELIEF_LN_YN AS COVID19_RELIEF_LN_YN,
        exp_format_columns.COVID19_RELIEF_LN_EFF_DATE AS COVID19_RELIEF_LN_EFF_DATE,
        exp_format_columns.COVID19_RELIEF_LN_INACTIVE_DT AS COVID19_RELIEF_LN_INACTIVE_DT,
        exp_format_columns.O_COVID19_IO_MOD_YN AS COVID19_IO_MOD_YN,
        exp_format_columns.COVID19_IO_MOD_EFF_DATE AS COVID19_IO_MOD_EFF_DATE,
        exp_format_columns.COVID19_IO_MOD_INACTIVE_DATE AS COVID19_IO_MOD_INACTIVE_DATE
    FROM exp_format_columns
)


SELECT * FROM final
