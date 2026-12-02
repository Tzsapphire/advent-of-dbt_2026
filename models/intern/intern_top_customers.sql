select
    customer_name,
    count_lifetime_orders,
    lifetime_spend
from {{ ref('customers') }}
where count_lifetime_orders > 10
order by lifetime_spend desc
limit 20
