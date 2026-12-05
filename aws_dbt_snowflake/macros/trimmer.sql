
{% macro trimmer(column_name) %}
    UPPER(TRIM({{ column_name | trim | upper }}))
{% endmacro %}