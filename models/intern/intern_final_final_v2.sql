with orders AS (
select * from {{ref('orders')}}
),

final as (
SELECT customer_id,
       count(*) as n,
			sum(order_total) AS total
from orders
group by customer_id),

   final_final as (
select *,
    case when total>100 then 'whale'   when total > 50 then 'regular' else 'visitor' end as segment
 from final
),

final_final_v2 as ( select * from final_final where n>1 ),

final_final_v2_REAL_USE_THIS AS (
    select segment,count(*) as customers , sum(total) total_spent from final_final_v2 group by 1
)

select * from final_final_v2_REAL_USE_THIS
