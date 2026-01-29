-- Every opportunity line item must belong to an existing opportunity.
-- Orphaned line items indicate a replication issue in the CRM source.

select
    li.line_item_id,
    li.opportunity_id

from {{ ref('stg_crm__opportunity_line_items') }} li
left join {{ ref('stg_crm__opportunities') }} o
    on li.opportunity_id = o.opportunity_id

where o.opportunity_id is null
