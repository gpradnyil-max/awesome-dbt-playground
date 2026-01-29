with source as (

    select * from {{ source('crm', 'accounts') }}
    where not is_deleted

),

renamed as (

    select
        id                                          as account_id,
        name                                        as account_name,
        industry,
        cast(annual_revenue * 100 as int64)         as annual_revenue_cents,
        cast(created_date as timestamp)             as created_at,
        _fivetran_synced                            as loaded_at

    from source

)

select * from renamed
