-- This macro takes a column name as an argument, trims any leading or trailing whitespace, and converts the string to uppercase.
{% macro trim_upper(column_name) %}
    upper(trim({{ column_name }}))
{% endmacro %}