with pipeline as (

    select * from {{ ref('int_opportunity_pipeline_stages') }}

),

final as (

    select
        opportunity_id,
        account_id,
        account_name,
        industry,
        opportunity_name,
        stage_name              as original_stage,
        normalized_stage,
        stage_order,
        is_stage_closed,
        is_stage_won,
        amount_cents,
        {{ cents_to_dollars('amount_cents') }}   as amount_dollars,
        close_date,
        created_at,
        date_diff(
            coalesce(
                case when is_stage_closed then close_date end,
                current_date()
            ),
            date(created_at),
            day
        )                       as days_in_pipeline,
        case
            when amount_cents >= 10000000 then 'enterprise'     -- $100k+
            when amount_cents >= 2500000  then 'mid_market'     -- $25k+
            when amount_cents >= 500000   then 'smb'            -- $5k+
            else 'self_serve'
        end                     as deal_size_segment

    from pipeline

)

select * from final
