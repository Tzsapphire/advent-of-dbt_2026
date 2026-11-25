select
    is_food_order,
    is_drink_order,
    count(*) as orders,
    avg(order_total) as avg_order
from {{ ref('orders') }}
group by 1, 2
