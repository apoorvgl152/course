-- Mapping: m_INSERT_STG2_DIM_MASTER_LINE_ACCOUNT
-- Target: STG2_DIM_MASTER_LINE_ACCOUNT
-- Source STG1_ACCTCOMMONLOAN_OPNDTA -> CTE stg1_acctcommonloan_opndta
-- Source Qualifier SQ_STG1_ACCTCOMMONLOAN_OPNDTA -> CTE sq_stg1_acctcommonloan_opndta
-- Lookup LKP_STG1_PMTTYP_OPNDTA -> CTE lkp_stg1_pmttyp_opndta
-- Lookup LKP_STG1_ACCTPMTHIST_OPNDTA -> CTE lkp_stg1_acctpmthist_opndta
-- Lookup LKP_STG1_ACCTRATEHIST_OPNDTA -> CTE lkp_stg1_acctratehist_opndta
-- Lookup LKP_STG1_ACCTPMTHIST_OPNDTA_SCHED_FREQ -> CTE lkp_stg1_acctpmthist_opndta_sched_freq
-- Lookup join LKP_STG1_ACCTPMTHIST_OPNDTA LEFT JOIN in CTE sq_joined
-- Lookup join LKP_STG1_ACCTRATEHIST_OPNDTA LEFT JOIN in CTE sq_joined
-- Expression EXP_PRE_LOOKUP variables -> CTE exp_pre_lookup_vars
-- Expression EXP_PRE_LOOKUP -> CTE exp_pre_lookup
-- Expression EXP_FORMAT_OUTPUT -> CTE exp_format_output
-- Final target column order -> CTE final

{{
    config(
        materialized='table'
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
    WHERE MAJOR_TYPE = 'MLN' AND ETL_LOAD_DATE = (SELECT MAX(ETL_LOAD_DATE) FROM {{ source('brz', 'stg1_acctcommonloan_opndta') }}  WHERE AS_OF_DATE = TO_DATE({{ SESSION_AS_OF_DATE() }}, 'MM/DD/YYYY') )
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

-- Connected lookups are left-joined to the source qualifier.
sq_joined AS (
    SELECT
        sq_stg1_acctcommonloan_opndta.*,
        lkp_stg1_acctpmthist_opndta.PMTAMT AS LKP_STG1_ACCTPMTHIST_OPNDTA__PMTAMT,
        lkp_stg1_acctratehist_opndta.EFFDATE AS LKP_STG1_ACCTRATEHIST_OPNDTA__EFFDATE,
        lkp_stg1_acctratehist_opndta.INTRATE AS LKP_STG1_ACCTRATEHIST_OPNDTA__INTRATE
    FROM sq_stg1_acctcommonloan_opndta
    LEFT JOIN lkp_stg1_acctpmthist_opndta ON lkp_stg1_acctpmthist_opndta.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
    LEFT JOIN lkp_stg1_acctratehist_opndta ON lkp_stg1_acctratehist_opndta.ACCTNBR = sq_stg1_acctcommonloan_opndta.ACCOUNT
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
        lkp_stg1_pmttyp_opndta.PMTTYPDESC AS LKP_STG1_PMTTYP_OPNDTA__PMTTYPDESC,
        lkp_stg1_acctpmthist_opndta_sched_freq.PMTCALPERIODCD AS LKP_STG1_ACCTPMTHIST_OPNDTA_SCHED_FREQ__PMTCALPERIODCD
    FROM exp_pre_lookup
    LEFT JOIN lkp_stg1_pmttyp_opndta ON lkp_stg1_pmttyp_opndta.PMTTYPCD = exp_pre_lookup.O_SCHEDULE_TYPE
    LEFT JOIN lkp_stg1_acctpmthist_opndta_sched_freq ON lkp_stg1_acctpmthist_opndta_sched_freq.ACCTNBR = exp_pre_lookup.ACCOUNT AND lkp_stg1_acctpmthist_opndta_sched_freq.PMTTYPCD = exp_pre_lookup.O_SCHEDULE_TYPE
),

exp_format_output AS (
    SELECT
        lkp_joined.*,
        lkp_joined.ACCOUNT AS ACCOUNT,
        TO_VARCHAR(lkp_joined.ACCOUNT) AS O_ACCOUNT_NUMBER,
        lkp_joined.MAJOR_DESCRIPTION AS MAJOR_DESCRIPTION,
        lkp_joined.MAJOR_TYPE AS MAJOR_TYPE,
        'NYCB' AS O_BANK_ABBR_NAME,
        lkp_joined.LN_OFF_NAME AS LN_OFF_NAME,
        lkp_joined.LKP_STG1_ACCTRATEHIST_OPNDTA__EFFDATE AS O_PENDING_RATE_CHANGE_DATE,
        lkp_joined.LKP_STG1_ACCTRATEHIST_OPNDTA__INTRATE AS O_PENDING_RATE,
        lkp_joined.LKP_STG1_ACCTPMTHIST_OPNDTA__PMTAMT AS O_PENDING_PAYMENT,
        lkp_joined.LKP_STG1_ACCTPMTHIST_OPNDTA_SCHED_FREQ__PMTCALPERIODCD AS SCHEDULE_FREQUENCY_DESC,
        lkp_joined.O_SCHEDULE_TYPE AS SCHEDULE_TYPE,
        lkp_joined.LKP_STG1_PMTTYP_OPNDTA__PMTTYPDESC AS SCHEDULE_TYPE_DESCRIPTION,
        {{ SESSION_START_TIME() }} AS O_CREATE_DATE,
        {{ SESSION_START_TIME() }} AS O_LAST_UPDATE_DATE,
        'FISERVOD' AS O_SOURCE_SYSTEM_NAME
    FROM lkp_joined
),

-- Target column order from the Informatica target definition.
final AS (
    SELECT
        exp_format_output.O_ACCOUNT_NUMBER AS ACCOUNT_NUMBER,
        exp_format_output.MAJOR_DESCRIPTION AS ACCOUNT_TYPE_DESC,
        exp_format_output.MAJOR_TYPE AS ACCOUNT_TYPE_CODE,
        exp_format_output.O_BANK_ABBR_NAME AS BANK_ABBR_NAME,
        exp_format_output.LN_OFF_NAME AS AGENT_OFFICER_ID,
        exp_format_output.O_PENDING_RATE_CHANGE_DATE AS PENDING_RATE_CHANGE_DATE,
        exp_format_output.O_PENDING_RATE AS PENDING_RATE,
        exp_format_output.O_PENDING_PAYMENT AS PENDING_PAYMENT,
        exp_format_output.SCHEDULE_FREQUENCY_DESC AS SCHEDULE_FREQUENCY_DESC,
        exp_format_output.SCHEDULE_TYPE AS SCHEDULE_TYPE,
        exp_format_output.SCHEDULE_TYPE_DESCRIPTION AS SCHEDULE_TYPE_DESCRIPTION,
        exp_format_output.O_CREATE_DATE AS CREATE_DATE,
        exp_format_output.O_LAST_UPDATE_DATE AS LAST_UPDATE_DATE,
        exp_format_output.O_SOURCE_SYSTEM_NAME AS SOURCE_SYSTEM_NAME
    FROM exp_format_output
)


SELECT * FROM final
