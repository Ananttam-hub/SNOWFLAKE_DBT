WITH CTE AS (
    SELECT 
    started_at,
    TO_TIMESTAMP(started_at)
    from {{ source('demo', 'bike_stage') }}
    where started_at != 'started_at'

)

select *
from CTE