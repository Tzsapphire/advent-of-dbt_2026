-- La dahtah, version 2: every number as a decimal, under a new name, quantity.
-- And four minutes in the iron was never enough: four and a half.
with

dahtah as (

    select * from {{ ref('recipe_dahtah', v=1) }}

)

select
    line_number,
    cast(case line_number when 6 then 4.5 else amount end as decimal(4, 1)) as quantity

from dahtah
