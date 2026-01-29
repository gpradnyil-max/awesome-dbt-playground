{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='revenue_id',
        partition_by={
            'field': 'order_date',
            'data_type': 'date',
            'granularity': 'day'
        }
    )
}}

with order_items as (

    select * from {{ ref('int_order_items_with_products') }}

),

orders as (

    select * from {{ ref('stg_erp__orders') }}

    {% if is_incremental() %}
    where order_date >= (select date_sub(max(order_date), interval 3 day) from {{ this }})
    {% endif %}

),

daily_category_revenue as (

    select
        o.order_date,
        oi.category,
        sum(oi.line_total_cents)    as total_revenue_cents,
        sum(oi.cost_total_cents)    as total_cost_cents,
        sum(oi.gross_profit_cents)  as gross_profit_cents,
        count(distinct o.order_id)  as order_count,
        sum(oi.quantity)            as units_sold

    from orders o
    inner join order_items oi on o.order_id = oi.order_id
    group by 1, 2

),

final as (

    select
        {{ dbt_utils.generate_surrogate_key(['order_date', 'category']) }}
                                            as revenue_id,
        order_date,
        category,
        total_revenue_cents,
        total_cost_cents,
        gross_profit_cents,
        order_count,
        units_sold,
        {{ cents_to_dollars('total_revenue_cents') }}   as total_revenue_dollars,
        {{ safe_divide('gross_profit_cents', 'total_revenue_cents') }} * 100
                                            as gross_margin_pct

    from daily_category_revenue

)

select * from final
