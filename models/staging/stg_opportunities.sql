with source as (
    select * from {{ ref('raw_opportunities') }}
),

renamed as (
    select
        opp_id,
        lead_id,
        cast(opened_date as date) as opp_opened_date,
        stage as opp_stage,
        cast(amount as decimal(12,2)) as opp_amount
    from source
)

select * from renamed