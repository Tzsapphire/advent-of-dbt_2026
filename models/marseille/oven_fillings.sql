-- How much of each filling Philly used, month by month.
with

dough as (

    select * from {{ ref('oven_dough') }}

),

oven_fillings as (

    select
        date_trunc('month', ordered_at) || ' ' || filling as batch_id,
        date_trunc('month', ordered_at) as bake_month,
        filling,
        count(*) as items_sold

    from dough
    where filling is not null

    group by 1, 2, 3

)

select * from oven_fillings
