with raw_suppliers as (
    select * from {{ source('pharma_source', 'suppliers_raw') }}
)

select
    id as supplier_id,
    max({{ trim_upper('name') }}) as supplier_name,
    max(city) as city,
    max(contact) as contact_number,
    max(lower(region)) as region
from raw_suppliers
group by 1