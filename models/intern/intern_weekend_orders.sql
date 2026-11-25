select
dayname(ordered_at) as weekday,
Count(*) as orders,
SUM(order_total) as sales
from {{ ref('orders') }}
where dayofweek(ordered_at) in (0,6)
group by 1
