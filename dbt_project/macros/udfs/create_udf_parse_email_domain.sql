{% macro create_udf_parse_email_domain() %}

    create or replace function {{ target.schema }}.udf_parse_email_domain(email string)
    returns string
    as (
        case
            when email is null then null
            when strpos(email, '@') = 0 then null
            else lower(substr(email, strpos(email, '@') + 1))
        end
    );

{% endmacro %}


{#- Inline macro version for use inside dbt models -#}
{% macro parse_email_domain(column_name) -%}
    case
        when {{ column_name }} is null then null
        when strpos({{ column_name }}, '@') = 0 then null
        else lower(substr({{ column_name }}, strpos({{ column_name }}, '@') + 1))
    end
{%- endmacro %}
