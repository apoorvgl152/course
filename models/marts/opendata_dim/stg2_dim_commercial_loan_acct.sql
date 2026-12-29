-- Mapping: m_INSERT_STG2_DIM_COMMERCIAL_LOAN_ACCT
-- Target: STG2_DIM_COMMERCIAL_LOAN_ACCT
-- Source STG1_ACCTCOMMONLOAN_OPNDTA -> CTE stg1_acctcommonloan_opndta
-- Source Qualifier SQ_STG1_ACCTCOMMONLOAN_OPNDTA -> CTE sq_stg1_acctcommonloan_opndta
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_CAP_IMPROV -> CTE lkp_stg1_acctuserdefined_opndta_cap_improv
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_PARTICIPANT_BANK_INFO -> CTE lkp_stg1_acctuserdefined_opndta_participant_bank_info
-- Lookup LKP_STG1_ACCTRATEHIST_OPNDTA -> CTE lkp_stg1_acctratehist_opndta
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_POLI_SUB -> CTE lkp_stg1_acctuserdefined_opndta_poli_sub
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_UNIT_DESCRIPTION -> CTE lkp_stg1_acctuserdefined_opndta_unit_description
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_CENSUS_TRACT_IND -> CTE lkp_stg1_acctuserdefined_opndta_census_tract_ind
-- Lookup LKP_STG1_ACCTPMTHIST_OPNDTA_SCHED_FREQ -> CTE lkp_stg1_acctpmthist_opndta_sched_freq
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWO_PLANS -> CTE lkp_stg1_acctlnrepplnoptint_opndta_two_plans
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_CLOSING_BROKER_NAME -> CTE lkp_stg1_acctuserdefined_opndta_closing_broker_name
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_DUP_PLANS -> CTE lkp_stg1_acctlnrepplnoptint_opndta_dup_plans
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_IND -> CTE lkp_stg1_acctuserdefined_opndta_ind
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_JRPT -> CTE lkp_stg1_acctuserdefined_opndta_jrpt
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_CLOSING_ATTORNEY_NAME -> CTE lkp_stg1_acctuserdefined_opndta_closing_attorney_name
-- Lookup LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD -> CTE lkp_stg1_acctwarnings_opndta_covid_mod
-- Lookup LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN -> CTE lkp_stg1_acctwarnings_opndta_covid_relief_ln
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_MCC_DATE -> CTE lkp_stg1_acctuserdefined_opndta_mcc_date
-- Lookup LKP_STG1_LOANINCOMETRACKHIST_MIE -> CTE lkp_stg1_loanincometrackhist_mie
-- Lookup LKP_STG1_PMTTYP_OPNDTA -> CTE lkp_stg1_pmttyp_opndta
-- Lookup LKP_STG1_ACCTPMTHIST_OPNDTA -> CTE lkp_stg1_acctpmthist_opndta
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_BOARD_DATE -> CTE lkp_stg1_acctuserdefined_opndta_board_date
-- Lookup LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD -> CTE lkp_stg1_acctwarnings_opndta_covid_int_mod
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_ONE_PLAN -> CTE lkp_stg1_acctlnrepplnoptint_opndta_one_plan
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_REVENUE_LEVEL_CODE -> CTE lkp_stg1_acctuserdefined_opndta_revenue_level_code
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_HIGHER_RISK_CI_LOAN_YN -> CTE lkp_stg1_acctuserdefined_opndta_higher_risk_ci_loan_yn
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_MREC_DATE -> CTE lkp_stg1_acctuserdefined_opndta_mrec_date
-- Lookup LKP_STG1_ACCTUSERDEFINED_OPNDTA_FOREIGN_DOM -> CTE lkp_stg1_acctuserdefined_opndta_foreign_dom
-- Lookup LKP_STG1_NG_MIE_ANALYS_TRKHST_MIE -> CTE lkp_stg1_ng_mie_analys_trkhst_mie
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_VAR -> CTE lkp_stg1_acctlnrepplnoptint_opndta_price_var
-- Lookup LKP_STG1_CALCSCHED_OPNDTA_ONEPLAN -> CTE lkp_stg1_calcsched_opndta_oneplan
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_ONEPLAN -> CTE lkp_stg1_acctlnrepplnoptint_opndta_price_oneplan
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_PRICE_PLAN_FIX -> CTE lkp_stg1_acctlnrepplnoptint_opndta_price_plan_fix
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS2 -> CTE lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans2
-- Lookup LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWODIFF_PLANS1 -> CTE lkp_stg1_acctlnrepplnoptint_opndta_twodiff_plans1
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_CAP_IMPROV LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_PARTICIPANT_BANK_INFO LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTRATEHIST_OPNDTA LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_POLI_SUB LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_UNIT_DESCRIPTION LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_CENSUS_TRACT_IND LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWO_PLANS LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_CLOSING_BROKER_NAME LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_DUP_PLANS LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_IND LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_JRPT LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_CLOSING_ATTORNEY_NAME LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_MCC_DATE LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_LOANINCOMETRACKHIST_MIE LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTPMTHIST_OPNDTA LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_BOARD_DATE LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_ONE_PLAN LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_REVENUE_LEVEL_CODE LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_HIGHER_RISK_CI_LOAN_YN LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_MREC_DATE LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTUSERDEFINED_OPNDTA_FOREIGN_DOM LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_NG_MIE_ANALYS_TRKHST_MIE LEFT JOIN in CTE sq_joined
-- Expression EXP_FORMAT_MIE -> CTE exp_format_mie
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
-- Expression EXP_FORMAT_OUTPUT variables -> CTE exp_format_output_vars
-- Expression EXP_FORMAT_OUTPUT -> CTE exp_format_output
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
and MAJOR_TYPE = 'CML'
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

lkp_stg1_acctuserdefined_opndta_participant_bank_info AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'U18'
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

lkp_stg1_acctuserdefined_opndta_unit_description AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'U772'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_census_tract_ind AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'U22'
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

lkp_stg1_acctuserdefined_opndta_closing_broker_name AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'U773'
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

lkp_stg1_acctuserdefined_opndta_ind AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'U784'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_jrpt AS (
    SELECT
        ACCTNBR,
        USERFIELDVALUEDESC,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'JRPT'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_closing_attorney_name AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'U774'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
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

lkp_stg1_acctuserdefined_opndta_mcc_date AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'U41'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_loanincometrackhist_mie AS (
    SELECT * FROM (
        SELECT   ACCT_NBR AS ACCT_NBR,
                   INCOME_TRACKING_HISTORY_DT AS INCOME_TRACKING_HISTORY_DT,
                   RENTREG AS RENTREG,
        SOURCE AS SOURCE
            FROM   {{ source('brz', 'stg1_loanincometrackhist_mie') }}
           WHERE   ETL_LOAD_DATE =
                      (SELECT   MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_loanincometrackhist_mie') }})
                 GROUP BY   ACCT_NBR,
                   INCOME_TRACKING_HISTORY_DT,
                   RENTREG,
        SOURCE
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCT_NBR ORDER BY ACCT_NBR) = 1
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

lkp_stg1_acctuserdefined_opndta_board_date AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'U43'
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

lkp_stg1_acctuserdefined_opndta_revenue_level_code AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'HREV'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_higher_risk_ci_loan_yn AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'HLHR'
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCTNBR ORDER BY ACCTNBR) = 1
),

lkp_stg1_acctuserdefined_opndta_mrec_date AS (
    SELECT
        ACCTNBR,
        VALUE
    FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }}
    WHERE ETL_LOAD_DATE = (SELECT MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctuserdefined_opndta') }})
AND USERFIELDCD = 'U42'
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

lkp_stg1_ng_mie_analys_trkhst_mie AS (
    SELECT * FROM (
        SELECT   ACCT_NBR AS ACCT_NBR,
                   INCOME_TRACKING_HISTORY_DT AS INCOME_TRACKING_HISTORY_DT,
                   RENTREG AS RENTREG,
        SOURCE AS SOURCE
            FROM   {{ source('brz', 'stg1_ng_mie_analys_trkhst_mie') }}
           WHERE   ETL_LOAD_DATE =
                      (SELECT   MAX (ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_ng_mie_analys_trkhst_mie') }})
                 GROUP BY   ACCT_NBR,
                   INCOME_TRACKING_HISTORY_DT,
                   RENTREG,
        SOURCE
    )
    -- VERIFY MULTIPLE-MATCH POLICY
    QUALIFY ROW_NUMBER() OVER (PARTITION BY ACCT_NBR ORDER BY ACCT_NBR) = 1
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
        lkp_stg1_acctuserdefined_opndta_cap_improv.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_CAP_IMPROV__VALUE,
        lkp_stg1_acctuserdefined_opndta_participant_bank_info.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_PARTICIPANT_BANK_INFO__VALUE,
        lkp_stg1_acctratehist_opndta.EFFDATE AS LKP_STG1_ACCTRATEHIST_OPNDTA__EFFDATE,
        lkp_stg1_acctratehist_opndta.INTRATE AS LKP_STG1_ACCTRATEHIST_OPNDTA__INTRATE,
        lkp_stg1_acctuserdefined_opndta_poli_sub.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_POLI_SUB__VALUE,
        lkp_stg1_acctuserdefined_opndta_unit_description.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_UNIT_DESCRIPTION__VALUE,
        lkp_stg1_acctuserdefined_opndta_census_tract_ind.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_CENSUS_TRACT_IND__VALUE,
        lkp_stg1_acctlnrepplnoptint_opndta_two_plans.TWO_PLANS AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_TWO_PLANS__TWO_PLANS,
        lkp_stg1_acctuserdefined_opndta_closing_broker_name.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_CLOSING_BROKER_NAME__VALUE,
        lkp_stg1_acctlnrepplnoptint_opndta_dup_plans.DUP_PLANS AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_DUP_PLANS__DUP_PLANS,
        lkp_stg1_acctuserdefined_opndta_ind.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_IND__VALUE,
        lkp_stg1_acctuserdefined_opndta_jrpt.USERFIELDVALUEDESC AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_JRPT__USERFIELDVALUEDESC,
        lkp_stg1_acctuserdefined_opndta_jrpt.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_JRPT__VALUE,
        lkp_stg1_acctuserdefined_opndta_closing_attorney_name.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_CLOSING_ATTORNEY_NAME__VALUE,
        lkp_stg1_acctwarnings_opndta_covid_mod.EFFDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__EFFDATE,
        lkp_stg1_acctwarnings_opndta_covid_mod.INACTIVEDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__INACTIVEDATE,
        lkp_stg1_acctwarnings_opndta_covid_mod.WRNFLAGCD AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__WRNFLAGCD,
        lkp_stg1_acctwarnings_opndta_covid_relief_ln.EFFDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__EFFDATE,
        lkp_stg1_acctwarnings_opndta_covid_relief_ln.INACTIVEDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__INACTIVEDATE,
        lkp_stg1_acctwarnings_opndta_covid_relief_ln.WRNFLAGCD AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__WRNFLAGCD,
        lkp_stg1_acctuserdefined_opndta_mcc_date.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_MCC_DATE__VALUE,
        lkp_stg1_loanincometrackhist_mie.RENTREG AS LKP_STG1_LOANINCOMETRACKHIST_MIE__RENTREG,
        lkp_stg1_loanincometrackhist_mie.SOURCE AS LKP_STG1_LOANINCOMETRACKHIST_MIE__SOURCE,
        lkp_stg1_acctpmthist_opndta.EFFDATE AS LKP_STG1_ACCTPMTHIST_OPNDTA__EFFDATE,
        lkp_stg1_acctpmthist_opndta.PMTAMT AS LKP_STG1_ACCTPMTHIST_OPNDTA__PMTAMT,
        lkp_stg1_acctuserdefined_opndta_board_date.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_BOARD_DATE__VALUE,
        lkp_stg1_acctwarnings_opndta_covid_int_mod.EFFDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__EFFDATE,
        lkp_stg1_acctwarnings_opndta_covid_int_mod.INACTIVEDATE AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__INACTIVEDATE,
        lkp_stg1_acctwarnings_opndta_covid_int_mod.WRNFLAGCD AS LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__WRNFLAGCD,
        lkp_stg1_acctlnrepplnoptint_opndta_one_plan.ONE_PLAN AS LKP_STG1_ACCTLNREPPLNOPTINT_OPNDTA_ONE_PLAN__ONE_PLAN,
        lkp_stg1_acctuserdefined_opndta_revenue_level_code.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_REVENUE_LEVEL_CODE__VALUE,
        lkp_stg1_acctuserdefined_opndta_higher_risk_ci_loan_yn.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_HIGHER_RISK_CI_LOAN_YN__VALUE,
        lkp_stg1_acctuserdefined_opndta_mrec_date.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_MREC_DATE__VALUE,
        lkp_stg1_acctuserdefined_opndta_foreign_dom.VALUE AS LKP_STG1_ACCTUSERDEFINED_OPNDTA_FOREIGN_DOM__VALUE,
        lkp_stg1_ng_mie_analys_trkhst_mie.RENTREG AS LKP_STG1_NG_MIE_ANALYS_TRKHST_MIE__RENTREG,
        lkp_stg1_ng_mie_analys_trkhst_mie.SOURCE AS LKP_STG1_NG_MIE_ANALYS_TRKHST_MIE__SOURCE
    FROM sq_stg1_acctcommonloan_opndta
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_cap_improv ON lkp_stg1_acctuserdefined_opndta_cap_improv.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_participant_bank_info ON lkp_stg1_acctuserdefined_opndta_participant_bank_info.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctratehist_opndta ON lkp_stg1_acctratehist_opndta.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_poli_sub ON lkp_stg1_acctuserdefined_opndta_poli_sub.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_unit_description ON lkp_stg1_acctuserdefined_opndta_unit_description.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_census_tract_ind ON lkp_stg1_acctuserdefined_opndta_census_tract_ind.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctlnrepplnoptint_opndta_two_plans ON lkp_stg1_acctlnrepplnoptint_opndta_two_plans.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_closing_broker_name ON lkp_stg1_acctuserdefined_opndta_closing_broker_name.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctlnrepplnoptint_opndta_dup_plans ON lkp_stg1_acctlnrepplnoptint_opndta_dup_plans.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_ind ON lkp_stg1_acctuserdefined_opndta_ind.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_jrpt ON lkp_stg1_acctuserdefined_opndta_jrpt.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_closing_attorney_name ON lkp_stg1_acctuserdefined_opndta_closing_attorney_name.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctwarnings_opndta_covid_mod ON lkp_stg1_acctwarnings_opndta_covid_mod.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctwarnings_opndta_covid_relief_ln ON lkp_stg1_acctwarnings_opndta_covid_relief_ln.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_mcc_date ON lkp_stg1_acctuserdefined_opndta_mcc_date.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_loanincometrackhist_mie ON lkp_stg1_loanincometrackhist_mie.ACCT_NBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctpmthist_opndta ON lkp_stg1_acctpmthist_opndta.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_board_date ON lkp_stg1_acctuserdefined_opndta_board_date.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctwarnings_opndta_covid_int_mod ON lkp_stg1_acctwarnings_opndta_covid_int_mod.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctlnrepplnoptint_opndta_one_plan ON lkp_stg1_acctlnrepplnoptint_opndta_one_plan.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_revenue_level_code ON lkp_stg1_acctuserdefined_opndta_revenue_level_code.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_higher_risk_ci_loan_yn ON lkp_stg1_acctuserdefined_opndta_higher_risk_ci_loan_yn.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_mrec_date ON lkp_stg1_acctuserdefined_opndta_mrec_date.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctuserdefined_opndta_foreign_dom ON lkp_stg1_acctuserdefined_opndta_foreign_dom.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_ng_mie_analys_trkhst_mie ON lkp_stg1_ng_mie_analys_trkhst_mie.ACCT_NBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
),

exp_format_mie AS (
    SELECT
        sq_joined.*,
        sq_joined.LKP_STG1_NG_MIE_ANALYS_TRKHST_MIE__RENTREG AS NG_RENTREG,
        sq_joined.LKP_STG1_LOANINCOMETRACKHIST_MIE__RENTREG AS MIE_RENTREG,
        CASE WHEN NOT ((sq_joined.LKP_STG1_NG_MIE_ANALYS_TRKHST_MIE__RENTREG IS NULL)) THEN 'NG' ELSE CASE WHEN NOT ((sq_joined.LKP_STG1_LOANINCOMETRACKHIST_MIE__RENTREG IS NULL)) THEN 'MIE' END END AS O_FLG_RENTREG,
        sq_joined.LKP_STG1_NG_MIE_ANALYS_TRKHST_MIE__SOURCE AS NG_SOURCE,
        sq_joined.LKP_STG1_LOANINCOMETRACKHIST_MIE__SOURCE AS MIE_SOURCE,
        CASE WHEN NOT ((sq_joined.LKP_STG1_NG_MIE_ANALYS_TRKHST_MIE__SOURCE IS NULL)) THEN 'NG' ELSE CASE WHEN NOT ((sq_joined.LKP_STG1_LOANINCOMETRACKHIST_MIE__SOURCE IS NULL)) THEN 'MIE' END END AS O_FLG_SOURCE
    FROM sq_joined
),

exp_pre_lookup_vars AS (
    SELECT
        exp_format_mie.*,
        CASE WHEN NOT ((exp_format_mie.MARGINFIXED IS NULL)) THEN '1' WHEN NOT ((exp_format_mie.MARGINPCT IS NULL)) THEN '2' ELSE '0' END AS V_PRIME_VARIANCE_CODE
    FROM exp_format_mie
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

exp_format_output_vars AS (
    SELECT
        mpl_exp_format_lookups.*,
        TO_DATE(mpl_exp_format_lookups.LKP_STG1_ACCTUSERDEFINED_OPNDTA_MCC_DATE__VALUE, 'YYYY-MM-DD') AS V_MCC_APPROVAL_DATE,
        TO_DATE(mpl_exp_format_lookups.LKP_STG1_ACCTUSERDEFINED_OPNDTA_MREC_DATE__VALUE, 'YYYY-MM-DD') AS V_MREC_BCC_APPROVAL_DATE,
        TO_DATE(mpl_exp_format_lookups.LKP_STG1_ACCTUSERDEFINED_OPNDTA_BOARD_DATE__VALUE, 'YYYY-MM-DD') AS V_BOARD_APPROVAL_DATE,
        CASE WHEN (mpl_exp_format_lookups.O_FLG_RENTREG = 'NG') THEN mpl_exp_format_lookups.NG_RENTREG ELSE CASE WHEN (mpl_exp_format_lookups.O_FLG_RENTREG = 'MIE') THEN mpl_exp_format_lookups.MIE_RENTREG END END AS V_FLG_RENTREG,
        CASE WHEN (mpl_exp_format_lookups.O_FLG_SOURCE = 'NG') THEN mpl_exp_format_lookups.NG_SOURCE ELSE CASE WHEN (mpl_exp_format_lookups.O_FLG_SOURCE = 'MIE') THEN mpl_exp_format_lookups.MIE_SOURCE END END AS V_FLG_SOURCE
    FROM mpl_exp_format_lookups
),

exp_format_output_vars_2 AS (
    SELECT
        exp_format_output_vars.*,
        CASE WHEN (exp_format_output_vars.V_FLG_RENTREG IS NULL) THEN NULL ELSE CASE TO_DECIMAL(exp_format_output_vars.V_FLG_RENTREG) WHEN 1 THEN 'Y' WHEN 2 THEN 'N' WHEN 3 THEN 'N/A' ELSE NULL END END AS V_MIE_RENT_REGULATED_IND
    FROM exp_format_output_vars
),

exp_format_output AS (
    SELECT
        exp_format_output_vars_2.*,
        exp_format_output_vars_2.ACCOUNT AS ACCOUNT,
        TO_VARCHAR(exp_format_output_vars_2.ACCOUNT) AS O_ACCOUNT_NUMBER,
        exp_format_output_vars_2.MAJOR_DESCRIPTION AS MAJOR_DESCRIPTION,
        exp_format_output_vars_2.MAJOR_TYPE AS MAJOR_TYPE,
        'NYCB' AS O_BANK_ABBR_NAME,
        'LOAN ' AS APPLSYSTM_CD,
        {{ SESSION_START_TIME() }} AS O_CREATE_LAST_UPD_DATE,
        'FISERVOD' AS O_SOURCE_SYSTEM_NAME,
        exp_format_output_vars_2.INTMETHCD AS INTMETHCD,
        exp_format_output_vars_2.INT_BASE AS INT_BASE,
        ((exp_format_output_vars_2.INTMETHCD || '-') || TO_VARCHAR(exp_format_output_vars_2.INT_BASE)) AS O_INTEREST_CALC_BASE,
        exp_format_output_vars_2.LN_OFF_NAME AS LN_OFF_NAME,
        exp_format_output_vars_2.LKP_STG1_ACCTRATEHIST_OPNDTA__EFFDATE AS O_PENDING_RATE_CHANGE_DATE,
        exp_format_output_vars_2.LKP_STG1_ACCTRATEHIST_OPNDTA__INTRATE AS O_PENDING_RATE,
        exp_format_output_vars_2.LKP_STG1_ACCTPMTHIST_OPNDTA__EFFDATE AS O_PENDING_PAYMENT_CHANGE_DATE,
        exp_format_output_vars_2.LKP_STG1_ACCTPMTHIST_OPNDTA__PMTAMT AS O_PENDING_PAYMENT,
        exp_format_output_vars_2.LKP_STG1_ACCTPMTHIST_OPNDTA_SCHED_FREQ__PMTCALPERIODCD AS SCHEDULE_FREQUENCY_DESC,
        exp_format_output_vars_2.O_SCHEDULE_TYPE AS SCHEDULE_TYPE,
        exp_format_output_vars_2.LKP_STG1_PMTTYP_OPNDTA__PMTTYPDESC AS SCHEDULE_TYPE_DESCRIPTION,
        exp_format_output_vars_2.O_PRIME_VARIANCE_PCT AS PRIME_VARIANCE_PCT,
        exp_format_output_vars_2.O_PRIME_VARIANCE_CODE AS PRIME_VARIANCE_CODE,
        exp_format_output_vars_2.O_PRIME_VARIANCE_DESC AS PRIME_VARIANCE_DESC,
        exp_format_output_vars_2.RATETYPCD AS VARIABLE_RATE_CODE,
        CALCSCHEDNAME AS CALCSCHEDNAME,
        'NYCB' AS ORIGINAL_BANK_ABBR_NAME,
        USERFIELDCD AS USERFIELDCD,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_IND__VALUE AS VALUE,
        CASE WHEN NOT ((exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_IND__VALUE IS NULL)) THEN exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_IND__VALUE ELSE NULL END AS O_REGULATION_O_IND,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_MCC_DATE__VALUE AS I_MCC_APPROVAL_DATE,
        CASE WHEN NOT ((exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_MCC_DATE__VALUE IS NULL)) THEN exp_format_output_vars_2.V_MCC_APPROVAL_DATE ELSE NULL END AS O_MCC_APPROVAL_DATE,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_MREC_DATE__VALUE AS I_MREC_BCC_APPROVAL_DATE,
        CASE WHEN NOT ((exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_MREC_DATE__VALUE IS NULL)) THEN exp_format_output_vars_2.V_MREC_BCC_APPROVAL_DATE ELSE NULL END AS O_MREC_BCC_APPROVAL_DATE,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_BOARD_DATE__VALUE AS I_BOARD_APPROVAL_DATE,
        CASE WHEN NOT ((exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_BOARD_DATE__VALUE IS NULL)) THEN exp_format_output_vars_2.V_BOARD_APPROVAL_DATE ELSE NULL END AS O_BOARD_APPROVAL_DATE,
        exp_format_output_vars_2.RATE_CHG_RND_METH_DESC AS RATE_CHG_RND_METH_DESC,
        exp_format_output_vars_2.PRICE_OPT_PLAN1_INDEX_NBR AS PRICE_OPT_PLAN1_INDEX_NBR,
        exp_format_output_vars_2.PRICE_OPT_PLAN1_MARGIN AS PRICE_OPT_PLAN1_MARGIN,
        exp_format_output_vars_2.PRICE_OPTPLAN1_RTCHG_FREQ_DESC AS PRICE_OPTPLAN1_RTCHG_FREQ_DESC,
        exp_format_output_vars_2.PRICE_OPT_PLAN2_INDEX_NBR AS PRICE_OPT_PLAN2_INDEX_NBR,
        exp_format_output_vars_2.PRICE_OPT_PLAN2_MARGIN AS PRICE_OPT_PLAN2_MARGIN,
        exp_format_output_vars_2.PRICE_OPTPLAN2_RTCHG_FREQ_DESC AS PRICE_OPTPLAN2_RTCHG_FREQ_DESC,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_CENSUS_TRACT_IND__VALUE AS I_ACCOUNT_CENSUS_TRACT_IND,
        CASE WHEN NOT ((exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_CENSUS_TRACT_IND__VALUE IS NULL)) THEN exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_CENSUS_TRACT_IND__VALUE ELSE NULL END AS O_ACCOUNT_CENSUS_TRACT_IND,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_UNIT_DESCRIPTION__VALUE AS I_UNIT_DESCRIPTION,
        CASE WHEN NOT ((exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_UNIT_DESCRIPTION__VALUE IS NULL)) THEN exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_UNIT_DESCRIPTION__VALUE ELSE NULL END AS O_UNIT_DESCRIPTION,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_CAP_IMPROV__VALUE AS CAPITAL_IMPROVEMENTS,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_FOREIGN_DOM__VALUE AS FOREIGN_DOMICILES,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_POLI_SUB__VALUE AS POLITICAL_SUBDIVISION,
        exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__WRNFLAGCD AS I_COVID19_2ND_MOD_YN,
        CASE WHEN NOT ((exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__WRNFLAGCD IS NULL)) THEN 'Y' ELSE NULL END AS O_COVID19_2ND_MOD_YN,
        exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__EFFDATE AS COVID19_2ND_MOD_EFF_DATE,
        exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_MOD__INACTIVEDATE AS COVID19_2ND_MOD_INACTIVE_DATE,
        exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__WRNFLAGCD AS I_COVID19_RELIEF_LN_YN,
        CASE WHEN NOT ((exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__WRNFLAGCD IS NULL)) THEN 'Y' ELSE NULL END AS O_COVID19_RELIEF_LN_YN,
        exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__EFFDATE AS COVID19_RELIEF_LN_EFF_DATE,
        exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_RELIEF_LN__INACTIVEDATE AS COVID19_RELIEF_LN_INACTIVE_DT,
        exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__WRNFLAGCD AS I_COVID19_IO_MOD_YN,
        CASE WHEN NOT ((exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__WRNFLAGCD IS NULL)) THEN 'Y' ELSE NULL END AS O_COVID19_IO_MOD_YN,
        exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__EFFDATE AS COVID19_IO_MOD_EFF_DATE,
        exp_format_output_vars_2.LKP_STG1_ACCTWARNINGS_OPNDTA_COVID_INT_MOD__INACTIVEDATE AS COVID19_IO_MOD_INACTIVE_DATE,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_PARTICIPANT_BANK_INFO__VALUE AS PARTICIPANT_BANK_INFO,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_CLOSING_BROKER_NAME__VALUE AS CLOSING_BROKER_NAME,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_CLOSING_ATTORNEY_NAME__VALUE AS CLOSING_ATTORNEY_NAME,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_REVENUE_LEVEL_CODE__VALUE AS REVENUE_LEVEL_CODE_VALUE,
        CASE WHEN (exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_REVENUE_LEVEL_CODE__VALUE IN ('1', '2', '3')) THEN exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_REVENUE_LEVEL_CODE__VALUE ELSE 'N/A' END AS O_REVENUE_LEVEL_CODE,
        CASE WHEN (exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_REVENUE_LEVEL_CODE__VALUE = '1') THEN 'GROSS ANNUAL REVENUE EQUAL OR LESS THAN $1,000,000.00' ELSE CASE WHEN (exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_REVENUE_LEVEL_CODE__VALUE = '2') THEN 'GROSS ANNUAL REVENUE GREATER THAN $1,000,000.00' ELSE CASE WHEN (exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_REVENUE_LEVEL_CODE__VALUE = '3') THEN 'GROSS ANNUAL REVENUE NOT KNOWN' ELSE 'NOT APPLICABLE' END END END AS O_REVENUE_LEVEL_DESCRIPTION,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_HIGHER_RISK_CI_LOAN_YN__VALUE AS HIGHER_RISK_CI_LOAN_YN,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_JRPT__VALUE AS I_JUNIOR_PARTICIPANT_CODE,
        CASE WHEN NOT ((exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_JRPT__VALUE IS NULL)) THEN exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_JRPT__VALUE ELSE NULL END AS O_JUNIOR_PARTICIPANT_CODE,
        exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_JRPT__USERFIELDVALUEDESC AS I_JUNIOR_PARTICIPANT_DESC,
        CASE WHEN NOT ((exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_JRPT__USERFIELDVALUEDESC IS NULL)) THEN exp_format_output_vars_2.LKP_STG1_ACCTUSERDEFINED_OPNDTA_JRPT__USERFIELDVALUEDESC ELSE NULL END AS O_JUNIOR_PARTICIPANT_DESC,
        exp_format_output_vars_2.NG_RENTREG AS NG_RENTREG,
        exp_format_output_vars_2.MIE_RENTREG AS MIE_RENTREG,
        exp_format_output_vars_2.O_FLG_RENTREG AS I_FLG_RENTREG,
        exp_format_output_vars_2.NG_SOURCE AS NG_SOURCE,
        exp_format_output_vars_2.MIE_SOURCE AS MIE_SOURCE,
        exp_format_output_vars_2.O_FLG_SOURCE AS I_FLG_SOURCE,
        CASE exp_format_output_vars_2.V_FLG_SOURCE WHEN 'BORROWER' THEN exp_format_output_vars_2.V_MIE_RENT_REGULATED_IND ELSE NULL END AS O_MIE_RENT_REGULATED_IND
    FROM exp_format_output_vars_2
),

final AS (
    SELECT
        exp_format_output.O_ACCOUNT_NUMBER AS ACCOUNT_NUMBER,
        exp_format_output.MAJOR_DESCRIPTION AS ACCOUNT_TYPE_DESC,
        exp_format_output.MAJOR_TYPE AS ACCOUNT_TYPE_CODE,
        exp_format_output.O_BANK_ABBR_NAME AS BANK_ABBR_NAME,
        exp_format_output.APPLSYSTM_CD AS APPLSYSTM_CD,
        exp_format_output.O_CREATE_LAST_UPD_DATE AS CREATE_DATE,
        exp_format_output.O_CREATE_LAST_UPD_DATE AS LAST_UPDATE_DATE,
        exp_format_output.O_SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME,
        exp_format_output.O_INTEREST_CALC_BASE AS INTEREST_CALC_BASE,
        exp_format_output.LN_OFF_NAME AS AGENT_OFFICER_ID,
        exp_format_output.O_PENDING_RATE_CHANGE_DATE AS PENDING_RATE_CHANGE_DATE,
        exp_format_output.O_PENDING_RATE AS PENDING_RATE,
        exp_format_output.O_PENDING_PAYMENT_CHANGE_DATE AS PENDING_PAYMENT_CHANGE_DATE,
        exp_format_output.O_PENDING_PAYMENT AS PENDING_PAYMENT,
        exp_format_output.SCHEDULE_FREQUENCY_DESC AS SCHEDULE_FREQUENCY_DESC,
        exp_format_output.SCHEDULE_TYPE AS SCHEDULE_TYPE,
        exp_format_output.SCHEDULE_TYPE_DESCRIPTION AS SCHEDULE_TYPE_DESCRIPTION,
        exp_format_output.PRIME_VARIANCE_PCT AS PRIME_VARIANCE_PCT,
        exp_format_output.PRIME_VARIANCE_CODE AS PRIME_VARIANCE_CODE,
        exp_format_output.PRIME_VARIANCE_DESC AS PRIME_VARIANCE_DESC,
        exp_format_output.VARIABLE_RATE_CODE AS VARIABLE_RATE_CODE,
        exp_format_output.PRICE_OPT_PLAN1_INDEX_NBR AS PRICE_OPT_PLAN1_INDEX_NBR,
        exp_format_output.PRICE_OPT_PLAN1_MARGIN AS PRICE_OPT_PLAN1_MARGIN,
        exp_format_output.PRICE_OPT_PLAN2_INDEX_NBR AS PRICE_OPT_PLAN2_INDEX_NBR,
        exp_format_output.PRICE_OPT_PLAN2_MARGIN AS PRICE_OPT_PLAN2_MARGIN,
        exp_format_output.ORIGINAL_BANK_ABBR_NAME AS ORIGINAL_BANK_ABBR_NAME,
        exp_format_output.O_MIE_RENT_REGULATED_IND AS MIE_RENT_REGULATED_IND,
        exp_format_output.O_REGULATION_O_IND AS REGULATION_O_IND,
        exp_format_output.O_MCC_APPROVAL_DATE AS MCC_APPROVAL_DATE,
        exp_format_output.O_MREC_BCC_APPROVAL_DATE AS MREC_BCC_APPROVAL_DATE,
        exp_format_output.O_BOARD_APPROVAL_DATE AS BOARD_APPROVAL_DATE,
        exp_format_output.RATE_CHG_RND_METH_DESC AS RATE_INDEX_ROUNDNG_FACTOR_DESC,
        exp_format_output.PRICE_OPTPLAN1_RTCHG_FREQ_DESC AS PRICE_OPTPLAN1_RTCHG_FREQ_DESC,
        exp_format_output.PRICE_OPTPLAN2_RTCHG_FREQ_DESC AS PRICE_OPTPLAN2_RTCHG_FREQ_DESC,
        exp_format_output.O_ACCOUNT_CENSUS_TRACT_IND AS ACCOUNT_CENSUS_TRACT_IND,
        exp_format_output.O_UNIT_DESCRIPTION AS UNIT_DESCRIPTION,
        exp_format_output.POLITICAL_SUBDIVISION AS POLITICAL_SUBDIVISION_LOAN_YN,
        exp_format_output.FOREIGN_DOMICILES AS FOREIGN_DOMICILES_LOAN_YN,
        exp_format_output.CAPITAL_IMPROVEMENTS AS CAPITAL_IMPROVEMENTS_LOAN_YN,
        exp_format_output.O_COVID19_2ND_MOD_YN AS COVID19_2ND_MOD_YN,
        exp_format_output.COVID19_2ND_MOD_EFF_DATE AS COVID19_2ND_MOD_EFF_DATE,
        exp_format_output.COVID19_2ND_MOD_INACTIVE_DATE AS COVID19_2ND_MOD_INACTIVE_DATE,
        exp_format_output.O_COVID19_RELIEF_LN_YN AS COVID19_RELIEF_LN_YN,
        exp_format_output.COVID19_RELIEF_LN_EFF_DATE AS COVID19_RELIEF_LN_EFF_DATE,
        exp_format_output.COVID19_RELIEF_LN_INACTIVE_DT AS COVID19_RELIEF_LN_INACTIVE_DT,
        exp_format_output.O_COVID19_IO_MOD_YN AS COVID19_IO_MOD_YN,
        exp_format_output.COVID19_IO_MOD_EFF_DATE AS COVID19_IO_MOD_EFF_DATE,
        exp_format_output.COVID19_IO_MOD_INACTIVE_DATE AS COVID19_IO_MOD_INACTIVE_DATE,
        exp_format_output.PARTICIPANT_BANK_INFO AS PARTICIPANT_BANK_INFO,
        exp_format_output.CLOSING_BROKER_NAME AS CLOSING_BROKER_NAME,
        exp_format_output.CLOSING_ATTORNEY_NAME AS CLOSING_ATTORNEY_NAME,
        exp_format_output.O_REVENUE_LEVEL_CODE AS REVENUE_LEVEL_CODE,
        exp_format_output.O_REVENUE_LEVEL_DESCRIPTION AS REVENUE_LEVEL_DESCRIPTION,
        exp_format_output.HIGHER_RISK_CI_LOAN_YN AS HIGHER_RISK_CI_LOAN,
        exp_format_output.O_JUNIOR_PARTICIPANT_CODE AS JUNIOR_PARTICIPANT_CODE,
        exp_format_output.O_JUNIOR_PARTICIPANT_DESC AS JUNIOR_PARTICIPANT_DESC
    FROM exp_format_output
)


SELECT * FROM final
