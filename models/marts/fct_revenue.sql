with revenue as (
    select * from {{ ref('stg_revenue') }}
),

opportunities as (
    select * from {{ ref('stg_opportunities') }}
)

select
    r.revenue_id,
    r.opp_id,
    o.lead_id,
    r.invoice_date,
    r.revenue_amount
from revenue r
left join opportunities o
    on r.opp_id = o.opp_id