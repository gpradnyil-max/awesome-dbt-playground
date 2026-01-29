{% macro create_tvf_date_spine() %}

    create or replace table function {{ target.schema }}.tvf_date_spine(
        start_date date,
        end_date date
    )
    as (
        select
            date_add(start_date, interval day_offset day) as date_day,
            extract(year from date_add(start_date, interval day_offset day)) as year,
            extract(month from date_add(start_date, interval day_offset day)) as month,
            extract(quarter from date_add(start_date, interval day_offset day)) as quarter,
            extract(dayofweek from date_add(start_date, interval day_offset day)) as day_of_week,
            format_date('%A', date_add(start_date, interval day_offset day)) as day_name,
            case
                when extract(dayofweek from date_add(start_date, interval day_offset day)) in (1, 7)
                then false
                else true
            end as is_weekday
        from unnest(generate_array(0, date_diff(end_date, start_date, day))) as day_offset
    );

{% endmacro %}
