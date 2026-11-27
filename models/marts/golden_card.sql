-- Both halves of the card, side by side, line by line.
with

cawd as (

    select * from {{ ref('recipe_cawd') }}

),

dahtah as (

    select * from {{ ref('recipe_dahtah', v=2) }}

),

card as (

    select
        cawd.line_number,
        -- Greisse: "2 slices, not 2.0 slices." The decimal only shows when it isn't .0
        replace(cawd.words, '___', regexp_replace(cast(dahtah.quantity as varchar), '\.0$', '')) as line

    from cawd
    inner join dahtah on dahtah.line_number = cawd.line_number

)

select * from card
