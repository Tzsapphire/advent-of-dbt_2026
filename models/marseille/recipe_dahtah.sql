-- La dahtah: El-hayass's half of the card. One number per line.
with

dahtah as (

    select * from {{ ref('marseille_dahtah') }}

)

select
    line_number,
    -- "une" is French for one: El-hayass wrote that line in words.
    cast(case amount when 'une' then '1' else amount end as integer) as amount

from dahtah
