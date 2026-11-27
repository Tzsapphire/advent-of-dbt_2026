-- The Golden Jaffle, printed for the counter: the title, then the card, line by line.
with

card as (

    select * from {{ ref('golden_card') }}

),

title as (

    select
        0 as line_number,
        'The Golden Jaffle' as line

),

recipe as (

    select line_number, line from title
    union all
    select line_number, line from card

)

select * from recipe
order by line_number
