{% macro session_start_time() %}
    '{{ var("session_start_time", run_started_at.strftime("%Y-%m-%d %H:%M:%S")) }}'
{% endmacro %}
