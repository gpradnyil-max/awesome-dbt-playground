{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='order_id',
        partition_by={
            'field': 'order_date',
            'data_type': 'date',
            'granularity': 'month'
        },
        cluster_by=['customer_id', 'order_status']
    )
}}

with orders as (

    select * from {{ ref('stg_erp__orders') }}

    {% if is_incremental() %}
    where order_date >= (select date_sub(max(order_date), interval 3 day) from {{ this }})
    {% endif %}

),

order_items as (

    select * from {{ ref('int_order_items_with_products') }}

),

order_totals as (

    select
        order_id,
        sum(line_total_cents)       as total_amount_cents,
        sum(cost_total_cents)       as total_cost_cents,
        sum(gross_profit_cents)     as gross_profit_cents,
        count(*)                    as item_count,
        count(distinct product_id)  as distinct_product_count

    from order_items
    group by 1

),

final as (

    select
        o.order_id,
        o.customer_id,
        o.order_date,
        o.order_status,
        o.currency_code,
        coalesce(ot.total_amount_cents, 0)      as total_amount_cents,
        coalesce(ot.total_cost_cents, 0)        as total_cost_cents,
        coalesce(ot.gross_profit_cents, 0)      as gross_profit_cents,
        coalesce(ot.item_count, 0)              as item_count,
        coalesce(ot.distinct_product_count, 0)  as distinct_product_count,
        {{ cents_to_dollars('coalesce(ot.total_amount_cents, 0)') }}
                                                as total_amount_dollars,
        o.loaded_at

    from orders o
    left join order_totals ot on o.order_id = ot.order_id

)

select * from final
