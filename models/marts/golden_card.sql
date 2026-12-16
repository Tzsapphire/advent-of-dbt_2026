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
        replace(cawd.words, '___', cast(dahtah.quantity as varchar)) as line

    from cawd
    inner join dahtah on dahtah.line_number = cawd.line_number

)

select * from card
