with source as (
    select * from {{ ref('raw_leads') }}
),

renamed as (
    select
        lead_id,
        cast(created_date as date) as lead_created_date,
        channel,
        company_size,
        status as lead_status
    from source
)

select * from renamed