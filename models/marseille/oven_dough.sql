-- Every item Philly sold, with the filling that went into it.
with

items as (

    select * from {{ ref('order_items') }}

),

fillings as (

    select * from {{ ref('fillings') }}

),

dough as (

    select
        items.order_item_id,
        items.product_id,
        items.ordered_at,
        fillings.filling

    from items
    left join fillings on items.product_id = fillings.product_id

)

select * from dough
