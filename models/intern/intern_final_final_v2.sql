with orders as (
    select * from {{ ref('orders') }}
),

customer_totals as (
    select
        customer_id,
        count(*) as n,
        sum(order_total) as total
    from orders
    group by 1
),

segmented as (
    select
        customer_id,
        n,
        total,
        case
            when total > 100 then 'whale'
            when total > 50 then 'regular'
            else 'visitor'
        end as segment
    from customer_totals
),

repeat_customers as (
    select
        customer_id,
        n,
        total,
        segment
    from segmented
    where n > 1
),

segment_summary as (
    select
        segment,
        count(*) as customers,
        sum(total) as total_spent
    from repeat_customers
    group by 1
)

select * from segment_summary
