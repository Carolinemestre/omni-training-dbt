select *
from {{ source('ecommerce', 'distribution_centers') }}
