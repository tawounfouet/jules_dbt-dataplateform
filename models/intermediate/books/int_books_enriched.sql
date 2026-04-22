with staging as (
    select * from {{ ref('stg_books') }}
),

enriched as (
    select
        *,
        -- Price segmentation logic
        case
            when price < 20 then 'cheap'
            when price >= 20 and price <= 40 then 'mid'
            when price > 40 then 'expensive'
            else 'unknown'
        end as price_segment,

        -- Value score
        (price * rating) as value_score
    from staging
)

select * from enriched
