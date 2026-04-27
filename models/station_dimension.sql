with cte as(

    select 
    distinct START_STATIO_ID as station_id,
    START_STATION_NAME as station_name,
    START_LAT as start_lat,
    START_LNG as start_lon

    from {{ source('demo', 'bike') }}
    where RIDE_ID != 'ride_id'
)

select *
from cte