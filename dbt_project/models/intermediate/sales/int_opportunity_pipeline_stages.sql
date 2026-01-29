with opportunities as (

    select * from {{ ref('int_opportunities_with_accounts') }}

),

stage_mapping as (

    select * from {{ ref('opportunity_stage_mapping') }}

),

with_stages as (

    select
        o.*,
        coalesce(sm.normalized_stage, o.stage_name) as normalized_stage,
        coalesce(sm.stage_order, 0)                 as stage_order,
        coalesce(sm.is_closed, o.is_closed)         as is_stage_closed,
        coalesce(sm.is_won, o.is_won)               as is_stage_won

    from opportunities o
    left join stage_mapping sm on o.stage_name = sm.source_stage

)

select * from with_stages
