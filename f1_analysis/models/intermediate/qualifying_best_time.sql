{{ config(materialized='table', schema = 'staging') }}

select
    q."raceId",
    q."driverId",
    q."constructorId",
    q."position",
    LEAST(
        (EXTRACT(MINUTE FROM q.q1::interval) * 60 + EXTRACT(SECOND FROM q.q1::interval)) * 1000,
        (EXTRACT(MINUTE FROM q.q2::interval) * 60 + EXTRACT(SECOND FROM q.q2::interval)) * 1000,
        (EXTRACT(MINUTE FROM q.q3::interval) * 60 + EXTRACT(SECOND FROM q.q3::interval)) * 1000
    ) AS best_time_ms
FROM
    {{ source('f1_analysis', 'qualifying') }} q
