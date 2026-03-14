with shipments as (
    select * from {{ ref('stg_shipments') }}
),

suppliers as (
    select * from {{ ref('stg_suppliers') }}
)

select
    ship.shipment_id,
    ship.medicine_name,
    ship.quantity,
    ship.shipment_date,
    ship.shipment_status,
    supp.supplier_name,
    supp.city as supplier_city,
    supp.contact_number
from shipments as ship
left join suppliers as supp 
    on ship.supplier_id = supp.supplier_id