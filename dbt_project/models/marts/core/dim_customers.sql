with erp_customers as (

    select
        customer_id,
        customer_name,
        email,
        email_domain,
        country_code,
        created_at,
        'erp' as source_system

    from {{ ref('stg_erp__customers') }}

),

orders_summary as (

    select
        customer_id,
        min(order_date) as first_order_date,
        max(order_date) as most_recent_order_date,
        count(distinct order_id) as lifetime_order_count

    from {{ ref('stg_erp__orders') }}
    group by 1

),

order_revenue as (

    select
        o.customer_id,
        sum(oi.line_total_cents) as lifetime_revenue_cents

    from {{ ref('stg_erp__orders') }} o
    inner join {{ ref('stg_erp__order_items') }} oi on o.order_id = oi.order_id
    group by 1

),

final as (

    select
        c.customer_id,
        c.customer_name,
        c.email,
        c.email_domain,
        c.country_code,
        c.source_system,
        c.created_at,
        os.first_order_date,
        os.most_recent_order_date,
        coalesce(os.lifetime_order_count, 0)        as lifetime_order_count,
        coalesce(r.lifetime_revenue_cents, 0)       as lifetime_revenue_cents,
        case
            when os.lifetime_order_count is null then 'prospect'
            when os.lifetime_order_count = 1 then 'new'
            when os.lifetime_order_count between 2 and 5 then 'active'
            else 'loyal'
        end                                         as customer_segment

    from erp_customers c
    left join orders_summary os on c.customer_id = os.customer_id
    left join order_revenue r on c.customer_id = r.customer_id

)

select * from final
