select *
from {{ source('demo', 'bike_stage') }}