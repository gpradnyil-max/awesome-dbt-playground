with order_items as (

    select * from {{ ref('stg_erp__order_items') }}

),

products as (

    select * from {{ ref('stg_erp__products') }}

),

joined as (

    select
        oi.order_item_id,
        oi.order_id,
        oi.product_id,
        p.product_name,
        p.category,
        oi.quantity,
        oi.unit_price_cents,
        oi.discount_pct,
        oi.line_total_cents,
        cast(p.cost_price_cents * oi.quantity as int64)     as cost_total_cents,
        oi.line_total_cents
            - cast(p.cost_price_cents * oi.quantity as int64)
                                                            as gross_profit_cents

    from order_items oi
    left join products p on oi.product_id = p.product_id

)

select * from joined
