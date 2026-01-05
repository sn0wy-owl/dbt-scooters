select
    started_at::date as date,
    count(*) as trips,
    max(price) / 100 as max_price_rub,
    avg(distance) / 1000 as avg_distance_km
from {{ ref('src_trips') }}
group by date
order by date