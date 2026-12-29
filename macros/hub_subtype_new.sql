{# New DIM_ACCOUNT rows from one subtype STG2 mapping.
   A subtype row is new when the hub has no current row for the mapping key.
   Master line supplies bank and application-system constants in the caller. #}
{% macro hub_subtype_new(
    stg2_model,
    remote_expr,
    applsystm_expr='s.APPLSYSTM_CD',
    bank_expr='s.BANK_ABBR_NAME',
    original_bank_expr='s.ORIGINAL_BANK_ABBR_NAME',
    join_bank_expr='s.BANK_ABBR_NAME'
) %}
    SELECT
        s.ACCOUNT_NUMBER,
        s.ACCOUNT_TYPE_DESC,
        s.LAST_UPDATE_DATE,
        s.SOURCE_SYSTEM_NAME,
        {{ applsystm_expr }} AS APPLSYSTM_CD,
        s.CREATE_DATE,
        CAST(NULL AS NUMBER) AS ACCT_OPENING_CHANNEL_NUMBER,
        {{ bank_expr }} AS BANK_ABBR_NAME,
        s.ACCOUNT_TYPE_CODE,
        {{ original_bank_expr }} AS ORIGINAL_BANK_ABBR_NAME,
        {{ remote_expr }} AS REMOTE_DEPOSIT_CAPTURE_YN_FLAG
    FROM {{ ref(stg2_model) }} s
    LEFT JOIN existing e
        ON e.ACCOUNT_NUMBER = s.ACCOUNT_NUMBER
       {% if (var('scd_type', 1) | int) == 2 %}
       AND {{ session_as_of_date(active=true, alias='e') }}
       {% endif %}
       AND e.ACCOUNT_TYPE_CODE = s.ACCOUNT_TYPE_CODE
       AND e.BANK_ABBR_NAME = {{ join_bank_expr }}
       AND e.SOURCE_SYSTEM_NAME = s.SOURCE_SYSTEM_NAME
    WHERE e.ACCOUNT_NUMBER IS NULL
{% endmacro %}
