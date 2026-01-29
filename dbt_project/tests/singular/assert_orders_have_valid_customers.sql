-- Every order in fct_orders must reference an existing customer in dim_customers.
-- Orphaned orders indicate a broken pipeline or missing source data.

select
    o.order_id,
    o.customer_id

from {{ ref('fct_orders') }} o
left join {{ ref('dim_customers') }} c
    on o.customer_id = c.customer_id

where c.customer_id is null
