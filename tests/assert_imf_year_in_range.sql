select *
from {{ ref('stg_imf_indicators') }}
where year < 2000 or year > extract(year from current_date)
