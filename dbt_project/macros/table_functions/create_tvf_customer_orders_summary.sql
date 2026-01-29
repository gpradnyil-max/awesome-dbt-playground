{% macro create_tvf_customer_orders_summary() %}

    create or replace table function {{ target.schema }}.tvf_customer_orders_summary(
        p_start_date date,
        p_end_date date,
        p_min_order_count int64
    )
    as (
        select
            customer_id,
            count(distinct order_id) as order_count,
            sum(total_amount_cents) as total_revenue_cents,
            round(cast(sum(total_amount_cents) as numeric) / 100, 2) as total_revenue_dollars,
            min(order_date) as first_order_date,
            max(order_date) as last_order_date
        from {{ target.schema }}.fct_orders
        where order_date between p_start_date and p_end_date
        group by customer_id
        having count(distinct order_id) >= p_min_order_count
    );

{% endmacro %}
