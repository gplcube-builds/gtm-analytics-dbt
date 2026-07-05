with leads as (
    select * from {{ ref('stg_leads') }}
)

select
    lead_id,
    lead_created_date,
    channel,
    company_size,
    lead_status
from leads