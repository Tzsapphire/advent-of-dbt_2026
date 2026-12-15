-- La dahtah: El-hayass's half of the card. One number per line.
with

dahtah as (

    select * from {{ ref('marseille_dahtah') }}

)

select
    line_number,
    -- try_cast(amount as integer) as amount
    cast(case amount when 'une' then '1' else amount end as integer) as amount

from dahtah
