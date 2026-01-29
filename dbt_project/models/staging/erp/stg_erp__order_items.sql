with source as (

    select * from {{ source('erp', 'order_items') }}

),

renamed as (

    select
        order_item_id,
        order_id,
        product_id,
        quantity,
        cast(unit_price * 100 as int64)             as unit_price_cents,
        coalesce(discount_pct, 0)                   as discount_pct,
        cast(
            unit_price * quantity * (1 - coalesce(discount_pct, 0) / 100) * 100
            as int64
        )                                           as line_total_cents,
        _sdc_received_at                            as loaded_at

    from source

)

select * from renamed
