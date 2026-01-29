-- Validates that fct_revenue has no negative revenue totals.
-- Negative revenue would indicate a data quality issue in upstream order data.

select
    revenue_id,
    order_date,
    category,
    total_revenue_cents

from {{ ref('fct_revenue') }}

where total_revenue_cents < 0
