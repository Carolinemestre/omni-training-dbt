select *
from {{ source('ecommerce', 'inventory_items') }}
