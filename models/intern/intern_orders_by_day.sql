SELECT ordered_at,count(*) as num_orders,sum(order_total) as   revenue
from {{ref('orders')}}
group by 1
ORDER BY 1
