with source as (

    select * from {{ source('erp', 'orders') }}

),

renamed as (

    select
        order_id,
        customer_id,
        cast(order_date as date)                    as order_date,
        status                                      as order_status,
        upper(currency_code)                        as currency_code,
        _sdc_received_at                            as loaded_at

    from source

)

select * from renamed
