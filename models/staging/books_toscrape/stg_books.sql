with source as (
    select * from {{ get_source_path('books_toscrape', 'books') }}
),

renamed as (
    select
        upc,
        title,
        -- Clean string to numeric by removing non-numeric characters (e.g. £)
        cast(regexp_replace(price_raw, '[^0-9.]', '', 'g') as numeric) as price,

        -- Convert textual rating to integer
        case lower(trim(rating_raw))
            when 'one' then 1
            when 'two' then 2
            when 'three' then 3
            when 'four' then 4
            when 'five' then 5
            else null
        end as rating,

        category,
        availability_raw,
        description,
        img_url,
        source_url
    from source
)

select * from renamed
