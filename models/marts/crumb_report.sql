-- The Old Toastmaster's crumb report.
-- Copy this file into models/marts/ to add it to the project.

with notes as (

    select * from {{ ref('toastmaster_notes') }}

),

crumbs as (

    select
        recipe_step,
        golden_crumbs,
        note
    from notes

)

select * from crumbs
