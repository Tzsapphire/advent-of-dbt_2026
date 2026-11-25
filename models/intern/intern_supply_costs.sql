select
    product_id,
    sum(supply_cost) as total_supply_cost
from {{ ref('supplies') }}
group by 1
