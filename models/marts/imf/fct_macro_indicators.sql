with enriched as (
    select * from {{ ref('int_imf_enriched') }}
),

-- Pivot the key macro indicators to get a single row per country per year
pivoted as (
    select
        country,
        country_label,
        year,
        max(case when indicator = 'NGDP_RPCH' then value end) as gdp_growth,
        max(case when indicator = 'PCPI_PCH' then value end) as inflation,
        max(case when indicator = 'LUR' then value end) as unemployment
    from enriched
    group by
        country,
        country_label,
        year
),

aggregated as (
    select
        country,
        country_label,
        avg(gdp_growth) as avg_gdp_growth,
        avg(inflation) as avg_inflation,
        avg(unemployment) as avg_unemployment
    from pivoted
    group by
        country,
        country_label
)

select * from aggregated
