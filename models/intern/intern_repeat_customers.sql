with customers as (
    select * from {{ ref('customers') }}
),

returning_customers as (
    select * from customers
    where customer_type = 'returning'
)

select
    customer_name,
    count_lifetime_orders,
    first_ordered_at
from returning_customers
