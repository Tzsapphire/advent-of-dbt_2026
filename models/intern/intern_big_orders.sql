with big as (
    select * from {{ ref('orders') }}
    where order_total > 15
)

select
    order_id,
    customer_id,
    order_total
from big
