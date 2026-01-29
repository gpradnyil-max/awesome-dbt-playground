with source as (

    select * from {{ source('crm', 'opportunity_line_items') }}
    where not is_deleted

),

renamed as (

    select
        id                                          as line_item_id,
        opportunity_id,
        product_name,
        quantity,
        cast(unit_price * 100 as int64)             as unit_price_cents,
        cast(total_price * 100 as int64)            as total_price_cents,
        _fivetran_synced                            as loaded_at

    from source

)

select * from renamed
