{% docs crm_account_id %}
The unique identifier for a CRM account (Salesforce Account ID).
This is the primary key from the source system and is used as-is (not a surrogate key).
{% enddocs %}

{% docs dim_customers %}
Unified customer dimension combining ERP customer master data with order history.

**Grain**: One row per customer.

**Source Systems**: ERP (primary). CRM account data is available for future identity resolution.

**Key Business Logic**:
- `customer_segment` is derived from `lifetime_order_count`:
  - `prospect`: 0 orders
  - `new`: 1 order
  - `active`: 2-5 orders
  - `loyal`: 6+ orders
- `lifetime_revenue_cents` is the sum of all order line item totals
{% enddocs %}

{% docs cents_explanation %}
Monetary values are stored as integers in cents to avoid floating-point precision issues.
Use the `cents_to_dollars` macro to convert for display purposes.
{% enddocs %}
