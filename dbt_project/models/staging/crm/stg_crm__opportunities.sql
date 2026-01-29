with source as (

    select * from {{ source('crm', 'opportunities') }}
    where not is_deleted

),

renamed as (

    select
        id                                          as opportunity_id,
        account_id,
        name                                        as opportunity_name,
        stage_name,
        cast(amount * 100 as int64)                 as amount_cents,
        cast(close_date as date)                    as close_date,
        is_won,
        is_closed,
        cast(created_date as timestamp)             as created_at,
        _fivetran_synced                            as loaded_at

    from source

)

select * from renamed
