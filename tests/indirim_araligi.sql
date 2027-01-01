select *
from {{ ref('fct_model_ozellikleri') }}
where discount < 0 or discount > 100