with opportunities as (
    select * from {{ ref('stg_opportunities') }}
),

leads as (
    select * from {{ ref('stg_leads') }}
)

select
    o.opp_id,
    o.lead_id,
    l.channel,
    l.company_size,
    o.opp_opened_date,
    o.opp_stage,
    o.opp_amount,
    case when o.opp_stage = 'closed_won' then 1 else 0 end as is_won
from opportunities o
left join leads l
    on o.lead_id = l.lead_id