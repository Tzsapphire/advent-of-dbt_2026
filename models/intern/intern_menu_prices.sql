select
    product_name,
    product_type,
    product_price
from {{ ref('products') }}
where product_price > 5
order by product_price desc
