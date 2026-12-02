select
    product_name,
    count(*) as times_sold
from {{ ref('order_items') }}
group by product_name
order by times_sold desc
