select *
from {{ source('ecommerce', 'events') }}
