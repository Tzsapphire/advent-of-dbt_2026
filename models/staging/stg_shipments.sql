with

source as (

    select * from {{ source('marseille', 'shipments') }}

),

renamed as (

    select
        strftime(shipped_on, '%Y-%m') || ' ' || filling as shipment_id,
        filling,
        portions,
        shipped_on

    from source

)

select * from renamed