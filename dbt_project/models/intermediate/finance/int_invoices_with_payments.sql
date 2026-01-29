with invoices as (

    select * from {{ ref('stg_erp__invoices') }}

),

with_aging as (

    select
        *,
        date_diff(current_date(), due_date, day) as days_past_due,
        case
            when invoice_status = 'paid' then 'Paid'
            when due_date >= current_date() then 'Current'
            when date_diff(current_date(), due_date, day) <= 30 then '1-30 Days'
            when date_diff(current_date(), due_date, day) <= 60 then '31-60 Days'
            when date_diff(current_date(), due_date, day) <= 90 then '61-90 Days'
            else '90+ Days'
        end as aging_bucket

    from invoices

)

select * from with_aging
