select * from {{ ref('locations') }} l
  join (select location_id, count(*) as orders_placed, sum(order_total) as total_sales from {{ ref('orders') }} group by location_id) o
 on l.location_id=o.location_id
