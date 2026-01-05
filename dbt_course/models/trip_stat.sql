select
    count(distinct id) as trips,
    count(distinct user_id) as users,
    avg(extract(minutes from finished_at - started_at)) / 60 as avg_duration_m,
    sum(price) / 100 as revenue_rub,
    count(price = 0 or null) * 100 / count(*) as free_trips_pct
from {{ ref('src_trips') }}