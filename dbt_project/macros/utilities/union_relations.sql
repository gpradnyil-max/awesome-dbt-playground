{#-
    Wrapper around dbt_utils.union_relations for consistent usage across the project.
-#}
{% macro union_relations(relations, column_override=none, include=none, exclude=none, source_column_name='_dbt_source_relation') -%}
    {{ dbt_utils.union_relations(
        relations=relations,
        column_override=column_override,
        include=include,
        exclude=exclude,
        source_column_name=source_column_name
    ) }}
{%- endmacro %}
