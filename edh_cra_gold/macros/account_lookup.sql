{% macro account_source_system(account_type_expression) %}
    case
        when position('{{ var("account_type_marker") }}' in {{ account_type_expression }}) > 0
            then '{{ var("pfsc_source_system_name") }}'
        else '{{ var("fiservod_source_system_name") }}'
    end
{% endmacro %}


{% macro account_type_code(account_type_expression) %}
    case
        when position('{{ var("account_type_marker") }}' in {{ account_type_expression }}) > 0
            then '{{ var("pfsc_account_type_code") }}'
        else '{{ var("cml_account_type_code") }}'
    end
{% endmacro %}
