with invoices as (

    select * from {{ ref('int_invoices_with_payments') }}

),

orders as (

    select * from {{ ref('stg_erp__orders') }}

),

final as (

    select
        i.invoice_id,
        i.order_id,
        o.customer_id,
        i.invoice_date,
        i.due_date,
        i.total_amount_cents,
        i.amount_paid_cents,
        i.outstanding_amount_cents,
        i.invoice_status,
        i.is_overdue,
        i.days_past_due,
        i.aging_bucket,
        {{ cents_to_dollars('i.total_amount_cents') }}          as total_amount_dollars,
        {{ cents_to_dollars('i.outstanding_amount_cents') }}    as outstanding_dollars

    from invoices i
    left join orders o on i.order_id = o.order_id

)

select * from final
