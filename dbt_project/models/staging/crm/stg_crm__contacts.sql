with source as (

    select * from {{ source('crm', 'contacts') }}
    where not is_deleted

),

renamed as (

    select
        id                                          as contact_id,
        account_id,
        concat(first_name, ' ', last_name)          as full_name,
        lower(email)                                as email,
        {{ parse_email_domain('email') }}           as email_domain,
        _fivetran_synced                            as loaded_at

    from source

)

select * from renamed
