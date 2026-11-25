select
    product_name,
    count(*) as times_sold
from {{ ref('order_items') }}
group by 1
order by 2 desc
