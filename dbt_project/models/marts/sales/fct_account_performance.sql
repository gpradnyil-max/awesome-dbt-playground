with opportunities as (

    select * from {{ ref('int_opportunity_pipeline_stages') }}

),

account_pipeline as (

    select
        account_id,
        account_name,
        industry,

        count(distinct opportunity_id)                          as total_opportunities,
        count(distinct case when is_stage_won then opportunity_id end)
                                                                as won_opportunities,
        count(distinct case when is_stage_closed and not is_stage_won then opportunity_id end)
                                                                as lost_opportunities,
        count(distinct case when not is_stage_closed then opportunity_id end)
                                                                as open_opportunities,

        coalesce(sum(amount_cents), 0)                          as total_pipeline_cents,
        coalesce(sum(case when is_stage_won then amount_cents end), 0)
                                                                as total_won_cents,
        coalesce(sum(case when not is_stage_closed then amount_cents end), 0)
                                                                as open_pipeline_cents,

        {{ safe_divide(
            'count(distinct case when is_stage_won then opportunity_id end)',
            'count(distinct case when is_stage_closed then opportunity_id end)'
        ) }} * 100                                              as win_rate_pct,

        avg(case when is_stage_closed
            then date_diff(close_date, date(created_at), day)
        end)                                                    as avg_days_to_close

    from opportunities
    group by 1, 2, 3

),

final as (

    select
        account_id,
        account_name,
        industry,
        total_opportunities,
        won_opportunities,
        lost_opportunities,
        open_opportunities,
        total_pipeline_cents,
        total_won_cents,
        open_pipeline_cents,
        {{ cents_to_dollars('total_won_cents') }}       as total_won_dollars,
        {{ cents_to_dollars('open_pipeline_cents') }}   as open_pipeline_dollars,
        win_rate_pct,
        avg_days_to_close

    from account_pipeline

)

select * from final
