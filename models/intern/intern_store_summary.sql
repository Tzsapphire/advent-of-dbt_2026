select
    l.*,
    o.orders_placed,
    o.total_sales
from {{ ref('locations') }} as l
inner join (
    select
        location_id,
        count(*) as orders_placed,
        sum(order_total) as total_sales
    from {{ ref('orders') }}
    group by location_id
) as o
    on l.location_id = o.location_id
