with raw_data as (
    select * from {{ source('pharma_source', 'shipments_raw') }}
)

select distinct
    ship_id as shipment_id,
    supp_id as supplier_id,
    lower(med_name) as medicine_name,
    qty as quantity,
    ship_date::date as shipment_date,
    -- ADD THIS LINE:
    lower(status) as shipment_status 
from raw_data