with

source as (

    select * from {{ source('marseille', 'shipments') }}

),

renamed as (

    select

        ----------  ids
        strftime(shipped_on, '%Y-%m') || ' ' || filling as shipment_id,

        ---------- text
        filling,

        ---------- numerics
        portions,

        ---------- dates
        shipped_on

    from source

)

select * from renamed
