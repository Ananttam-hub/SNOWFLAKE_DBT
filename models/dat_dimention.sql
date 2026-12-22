WITH CTE AS (
    SELECT 
    
    TO_TIMESTAMP(started_at) AS STARTED_AT,
    DATE(TO_TIMESTAMP(started_at)) AS DATE_STARTED_AT,
    HOUR(TO_TIMESTAMP(started_at)) AS HOUR_STARTED_AT,
    DAYNAME(TO_TIMESTAMP(started_at)),
    
    {{date_type('started_at')}} as date_type,

    
   {{season('started_at')}} AS STATION_OF_YEAR


    from {{ source('demo', 'bike_stage') }}
    where started_at != 'started_at'

)

select *
from CTE