{{ config(materialized='table', schema = 'staging') }}

with source_data as (

    select c."name" as circuitName, c.country as circuitCountry , r2."year", d.forename as firstName, d.surname as lastName
    from {{ source('f1_analysis', 'results') }} r 
    join {{ source('f1_analysis', 'drivers') }} d on d."driverId"  = r."driverId" 
    join {{ source('f1_analysis', 'races') }} r2 on r2."raceId" = r."raceId" 
    join {{ source('f1_analysis', 'circuits') }} c on c."circuitId" = r2."circuitId" 
    where r."position" = 1

)

select *
from source_data