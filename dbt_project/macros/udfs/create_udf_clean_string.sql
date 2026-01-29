{% macro create_udf_clean_string() %}

    create or replace function {{ target.schema }}.udf_clean_string(input_string string)
    returns string
    as (
        regexp_replace(
            trim(input_string),
            r'\s+',
            ' '
        )
    );

{% endmacro %}


{#- Inline macro version for use inside dbt models (no UDF dependency) -#}
{% macro clean_string(column_name) -%}
    regexp_replace(trim({{ column_name }}), r'\s+', ' ')
{%- endmacro %}
