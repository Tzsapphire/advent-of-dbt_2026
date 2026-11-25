with big as (
select * from {{ ref('orders') }}
    where order_total > 15
  )
SELECT   order_id, customer_id,   order_total
FROM big
