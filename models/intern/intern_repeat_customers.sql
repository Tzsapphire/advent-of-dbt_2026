with c as (select * from {{ ref('customers') }}),

r as (
    select * from c
    where customer_type = 'returning'
)

select
    customer_name,
    count_lifetime_orders,
    first_ordered_at
from r
