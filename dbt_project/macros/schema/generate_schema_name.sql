{% macro generate_schema_name(custom_schema_name, node) -%}

    {#-
        Multi-environment schema routing strategy:

        Target  | Custom Schema | Result
        --------|---------------|---------------------------
        dev     | staging       | dev_staging
        dev     | (none)        | dev_analytics_dev
        uat     | staging       | uat_staging
        uat     | (none)        | uat_analytics_uat
        prod    | staging       | staging
        prod    | (none)        | analytics_prod

        In production, schemas are clean (no prefix).
        In dev/uat, schemas are prefixed with the target name for isolation.
    -#}

    {%- set default_schema = target.schema -%}

    {%- if target.name == 'prod' -%}

        {%- if custom_schema_name is not none -%}
            {{ custom_schema_name | trim }}
        {%- else -%}
            {{ default_schema }}
        {%- endif -%}

    {%- else -%}

        {%- if custom_schema_name is not none -%}
            {{ target.name }}_{{ custom_schema_name | trim }}
        {%- else -%}
            {{ target.name }}_{{ default_schema }}
        {%- endif -%}

    {%- endif -%}

{%- endmacro %}
