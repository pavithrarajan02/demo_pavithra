{% macro clean_string(input_string) %}
    lower(trim({{input_string}}))
{% endmacro %}