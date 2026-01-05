{{ config(materialized = 'view') }}

select *
from {{ source('scooters_raw', 'users') }}