with

source as (

    select * from {{ ref('supplier_ledger') }}

),

renamed as (

    select

        ----------  ids
        sku as product_id,

        ---------- text
        filling,
        supplier,
        filling_origin,
        signed_by

    from source

)

select * from renamed
