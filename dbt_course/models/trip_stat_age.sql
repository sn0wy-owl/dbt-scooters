with age_date_count as (select
    extract(year from t.started_at) - extract(year from u.birth_date) as age,
    started_at::date as date,
    count(*) as trips
from {{ ref('src_trips') }} t
join {{ ref('src_users') }} u on t.user_id = u.id
group by age, date)

select
    age,
    avg(trips) as avg_trips_daily
from age_date_count
group by age
order by age