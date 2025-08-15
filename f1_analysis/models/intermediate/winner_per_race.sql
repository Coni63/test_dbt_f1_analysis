{{ config(materialized='table', schema = 'staging') }}

with source_data as (

    select c."name" as circuitName, c.country as circuitCountry , r2."year", d.forename as firstName, d.surname as lastName
    from {{ source('f1', 'results') }} r 
    join {{ source('f1', 'drivers') }} d on d."driverId"  = r."driverId" 
    join {{ source('f1', 'races') }} r2 on r2."raceId" = r."raceId" 
    join {{ source('f1', 'circuits') }} c on c."circuitId" = r2."circuitId" 
    where r."position" = 1

)

select *
from source_data