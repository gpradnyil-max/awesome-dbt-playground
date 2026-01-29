with source as (

    select * from {{ source('erp', 'customers') }}
    where is_active

),

renamed as (

    select
        customer_id,
        {{ clean_string('customer_name') }}         as customer_name,
        lower(email)                                as email,
        {{ parse_email_domain('email') }}           as email_domain,
        upper(country_code)                         as country_code,
        cast(created_at as timestamp)               as created_at,
        cast(updated_at as timestamp)               as updated_at,
        _sdc_received_at                            as loaded_at

    from source

)

select * from renamed
