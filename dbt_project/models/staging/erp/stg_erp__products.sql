with source as (

    select * from {{ source('erp', 'products') }}
    where is_active

),

renamed as (

    select
        product_id,
        product_name,
        category,
        cast(unit_price * 100 as int64)             as unit_price_cents,
        cast(cost_price * 100 as int64)             as cost_price_cents,
        {{ safe_divide('(unit_price - cost_price)', 'unit_price') }} * 100
                                                    as profit_margin_pct,
        _sdc_received_at                            as loaded_at

    from source

)

select * from renamed
