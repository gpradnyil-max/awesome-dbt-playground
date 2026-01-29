{#-
    Thin wrapper around dbt_utils.generate_surrogate_key for consistency.
    Swap the hashing algorithm project-wide by changing this single macro.
-#}
{% macro generate_surrogate_key(field_list) -%}
    {{ dbt_utils.generate_surrogate_key(field_list) }}
{%- endmacro %}
