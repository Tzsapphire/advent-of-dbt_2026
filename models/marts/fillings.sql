with

ledger as (

    select * from {{ ref('stg_supplier_ledger') }}

),

fillings as (

    select
        product_id,
        filling,
        filling_origin

    from ledger

)

select * from fillings
