with source as (
    select * from {{ get_source_path('imf', 'indicators') }}
),

renamed as (
    select
        indicator,
        indicator_label,
        country,
        country_label,
        cast(year as integer) as year,
        cast(value as float) as value
    from source
)

select * from renamed
