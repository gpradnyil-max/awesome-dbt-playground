{% docs __overview__ %}

# Awesome dbt Playground - Data Warehouse

## Architecture

This dbt project implements a **layered medallion architecture** on BigQuery:

| Layer | Materialization | Purpose |
|-------|----------------|---------|
| **Staging** | `view` | 1:1 source mirrors — rename, cast, filter deleted rows |
| **Intermediate** | `ephemeral` | Business logic, joins, enrichment (no warehouse objects) |
| **Marts** | `table` / `incremental` | Consumption-ready dimensions and facts |

## Source Systems

| System | Schema | Loader | Tables |
|--------|--------|--------|--------|
| **CRM** (Salesforce) | `raw_crm` | Fivetran | accounts, contacts, opportunities, opportunity_line_items |
| **ERP** (NetSuite) | `raw_erp` | Stitch | customers, products, orders, order_items, invoices |

## Data Domains

### Core (Shared Dimensions)
- `dim_customers` — Unified customer dimension with lifetime metrics and segmentation
- `dim_products` — Product catalog with aggregate sales performance

### Finance
- `fct_orders` — Order fact with line item totals (incremental, partitioned by month)
- `fct_revenue` — Daily revenue by product category (incremental, partitioned by day)
- `fct_invoices` — Invoice aging and payment status

### Sales
- `fct_sales_pipeline` — Opportunity pipeline with normalized stages and deal sizing
- `fct_account_performance` — Account-level win rates and pipeline metrics

## Environments

| Target | BigQuery Project | Dataset Prefix | Schema Example |
|--------|-----------------|----------------|----------------|
| `dev` | my-dev-project | `dev_` | `dev_staging`, `dev_marts` |
| `uat` | my-uat-project | `uat_` | `uat_staging`, `uat_marts` |
| `prod` | my-prod-project | *(none)* | `staging`, `marts` |

## Running Locally

```bash
# Authenticate with Google Cloud
gcloud auth application-default login

# Install dbt packages
dbt deps

# Run the full project against dev
dbt build --target dev

# Run only finance models
dbt build --select tag:finance

# Generate and serve documentation
dbt docs generate && dbt docs serve
```

## Monetary Values

All monetary values are stored as **integer cents** to avoid floating-point precision issues.
Use the `cents_to_dollars` macro for display conversion.

{% enddocs %}
