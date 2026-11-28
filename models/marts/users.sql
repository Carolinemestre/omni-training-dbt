select *
from {{ source('ecommerce', 'users') }}
