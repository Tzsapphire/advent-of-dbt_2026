with locations as (

    select * from {{ ref('locations') }}

),

orders as (

    select
        location_id,
        count(*) as orders_placed,
        sum(order_total) as total_sales
    from {{ ref('orders') }}
    group by 1

),

final as (

    select
        locations.location_id,
        locations.location_name,
        locations.tax_rate,
        locations.opened_date,
        orders.orders_placed,
        orders.total_sales
    from locations
    inner join orders
        on locations.location_id = orders.location_id

)

select * from final
