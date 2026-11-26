with

items as (

    select * from {{ ref('order_items') }}

),

fillings as (

    select * from {{ ref('fillings') }}

),

revenue_by_filling as (

    select
        items.product_id,
        fillings.filling,
        fillings.filling_origin,

        count(*) as items_sold,
        sum(items.product_price) as revenue

    from items
    inner join fillings on items.product_id = fillings.product_id

    group by 1, 2, 3

)

select * from revenue_by_filling
