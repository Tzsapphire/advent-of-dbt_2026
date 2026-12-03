-- Every order, with the discount of the promo it was placed in (0 when there was none).

with

orders as (

    select
        order_id,
        cast(ordered_at as date) as ordered_on,
        subtotal_cents

    from {{ ref('orders') }}

),

promos as (

    select
        promo_name,
        starts_on,
        ends_on,
        discount_pct

    from {{ ref('holiday_promos') }}

),

orders_with_promo as (

    select
        orders.order_id,
        orders.ordered_on,
        orders.subtotal_cents,
        promos.promo_name,
        coalesce(promos.discount_pct, 0) as discount_pct

    from orders
    left join promos
        on orders.ordered_on >= promos.starts_on
        and orders.ordered_on <= promos.ends_on

),

final as (

    select
        order_id,
        ordered_on,
        promo_name,
        subtotal_cents,
        cast(round(subtotal_cents * discount_pct / 100.0) as integer) as discount_cents

    from orders_with_promo

)

select
    *,
    subtotal_cents - discount_cents as total_after_promo_cents

from final
