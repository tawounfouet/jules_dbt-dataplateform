with staging as (
    select * from {{ ref('stg_imf_indicators') }}
),

pivoted as (
    -- Assuming indicator codes like NGDP_RPCH (Growth), PCPI_PCH (Inflation), GGXWDG_NGDP (Debt) exist in the source.
    -- We can just enrich the raw tabular data with flags based on the indicator type and value.
    select
        *,
        -- Growth regimes (e.g., indicator = NGDP_RPCH is often real GDP growth)
        case
            when indicator = 'NGDP_RPCH' and value > 0 then 'positive_growth'
            when indicator = 'NGDP_RPCH' and value <= 0 then 'negative_growth'
            else null
        end as growth_regime,

        -- Inflation bands (e.g., indicator = PCPI_PCH is often inflation)
        case
            when indicator = 'PCPI_PCH' and value < 2 then 'low_inflation'
            when indicator = 'PCPI_PCH' and value >= 2 and value <= 5 then 'target_inflation'
            when indicator = 'PCPI_PCH' and value > 5 and value <= 10 then 'high_inflation'
            when indicator = 'PCPI_PCH' and value > 10 then 'hyper_inflation'
            else null
        end as inflation_band,

        -- Debt stress flag (e.g., indicator = GGXWDG_NGDP is often gross debt as % of GDP)
        case
            when indicator = 'GGXWDG_NGDP' and value > 90 then true
            when indicator = 'GGXWDG_NGDP' and value <= 90 then false
            else null
        end as is_debt_stress
    from staging
)

select * from pivoted
