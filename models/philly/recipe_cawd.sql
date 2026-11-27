-- The cawd: Greisse's half of the card. The words, and a gap where each number goes.
with

cawd as (

    select * from {{ ref('philly_cawd') }}

)

select
    line_number,
    words

from cawd
