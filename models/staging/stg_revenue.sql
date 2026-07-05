with source as (
    select * from {{ ref('raw_revenue') }}
),

renamed as (
    select
        revenue_id,
        opp_id,
        cast(invoice_date as date) as invoice_date,
        cast(amount as decimal(12,2)) as revenue_amount
    from source
)

select * from renamed