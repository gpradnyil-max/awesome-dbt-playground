with source as (

    select * from {{ source('erp', 'invoices') }}

),

renamed as (

    select
        invoice_id,
        order_id,
        cast(invoice_date as date)                  as invoice_date,
        cast(due_date as date)                      as due_date,
        cast(total_amount * 100 as int64)           as total_amount_cents,
        cast(amount_paid * 100 as int64)            as amount_paid_cents,
        cast((total_amount - amount_paid) * 100 as int64)
                                                    as outstanding_amount_cents,
        status                                      as invoice_status,
        case
            when status != 'paid' and cast(due_date as date) < current_date()
            then true
            else false
        end                                         as is_overdue,
        _sdc_received_at                            as loaded_at

    from source

)

select * from renamed
