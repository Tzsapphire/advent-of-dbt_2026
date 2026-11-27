{{ config(catalog_name='vieux_port', schema='philly') }}

with

shipped as (

    select * from {{ ref('stg_shipments') }}

),

sold as (

    select * from {{ ref('oven_fillings') }}

),

balance as (

    select
        shipped.shipment_id,
        shipped.shipped_on as month_start,
        shipped.filling,
        shipped.portions as portions_shipped,
        sold.items_sold,
        shipped.portions - sold.items_sold as portions_left

    from shipped
    inner join sold
        on cast(sold.bake_month as date) = shipped.shipped_on
        and sold.filling = shipped.filling

)

select * from balance
