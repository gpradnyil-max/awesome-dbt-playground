with products as (

    select * from {{ ref('stg_erp__products') }}

),

product_sales as (

    select
        product_id,
        sum(quantity) as total_units_sold,
        sum(line_total_cents) as total_revenue_cents,
        count(distinct order_id) as order_count

    from {{ ref('stg_erp__order_items') }}
    group by 1

),

final as (

    select
        p.product_id,
        p.product_name,
        p.category,
        p.unit_price_cents,
        p.cost_price_cents,
        p.profit_margin_pct,
        coalesce(ps.total_units_sold, 0)        as total_units_sold,
        coalesce(ps.total_revenue_cents, 0)     as total_revenue_cents,
        coalesce(ps.order_count, 0)             as order_count

    from products p
    left join product_sales ps on p.product_id = ps.product_id

)

select * from final
