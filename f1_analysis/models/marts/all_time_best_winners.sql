{{ config(materialized='table', schema = 'marts') }}

select wpr.firstname, wpr.lastname, count(*) as victory
from {{ ref('winner_per_race') }} wpr
group by wpr.firstname, wpr.lastname
order by victory desc
limit 10