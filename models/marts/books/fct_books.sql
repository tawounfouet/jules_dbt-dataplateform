with enriched as (
    select * from {{ ref('int_books_enriched') }}
),

aggregated as (
    select
        category,
        count(upc) as total_books,
        avg(price) as avg_price,
        avg(rating) as avg_rating
    from enriched
    group by category
)

select * from aggregated
