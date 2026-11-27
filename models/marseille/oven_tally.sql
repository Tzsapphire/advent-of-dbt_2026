-- For every item sold, how many items Philly had sold by then.
-- When the tally gets near a delivery, it's time to send more filling.
with

dough as (

    select * from {{ ref('oven_dough') }}

),

tally as (

    select
        dough.order_item_id,
        dough.ordered_at,
        count(*) as items_so_far

    from dough
    inner join dough as earlier
        on earlier.ordered_at <= dough.ordered_at

    group by 1, 2

)

select * from tally
