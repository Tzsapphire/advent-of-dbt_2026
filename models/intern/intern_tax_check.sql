select
    order_id,
    subtotal,
    tax_paid,
    round(subtotal * 0.06, 2) as expected_tax
from {{ ref('orders') }}
where round(subtotal * 0.06, 2) <> tax_paid
