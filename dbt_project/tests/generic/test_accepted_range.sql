{% test accepted_range(model, column_name, min_value=none, max_value=none, inclusive=true) %}

    select
        {{ column_name }} as out_of_range_value
    from {{ model }}
    where {{ column_name }} is not null
    {% if min_value is not none %}
      and {{ column_name }} {% if not inclusive %}<{% else %}<={% endif %} {{ min_value }}
    {% endif %}
    {% if max_value is not none %}
      and {{ column_name }} {% if not inclusive %}>{% else %}>={% endif %} {{ max_value }}
    {% endif %}

{% endtest %}
