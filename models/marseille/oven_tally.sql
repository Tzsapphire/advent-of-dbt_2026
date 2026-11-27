-- For every item sold, how many items Philly had sold by then.
-- When the tally gets near a delivery, it's time to send more filling.
with

dough as (

    select * from {{ ref('oven_dough') }}

),

tally as (

    select
        order_item_id,
        ordered_at,
        -- a running count: every item up to this one's time, ties included
        count(*) over (order by ordered_at) as items_so_far

    from dough

)

select * from tally
