select *
from {{ ref('stg_imf_indicators') }}
where value is null
