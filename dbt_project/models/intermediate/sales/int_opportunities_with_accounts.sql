with opportunities as (

    select * from {{ ref('stg_crm__opportunities') }}

),

accounts as (

    select * from {{ ref('stg_crm__accounts') }}

),

joined as (

    select
        o.opportunity_id,
        o.account_id,
        a.account_name,
        a.industry,
        o.opportunity_name,
        o.stage_name,
        o.amount_cents,
        o.close_date,
        o.is_won,
        o.is_closed,
        o.created_at

    from opportunities o
    left join accounts a on o.account_id = a.account_id

)

select * from joined
