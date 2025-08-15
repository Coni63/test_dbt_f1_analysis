{{ config(materialized='table', schema = 'marts') }}

WITH average_time AS (
    SELECT
        qt."constructorId",
        qt."driver1_id",
        qt."driver2_id",
        ROUND(AVG(qt."delta_ms")) AS delta_ms,
        COUNT(qt."delta_ms") AS num_races
    FROM
        {{ ref('qualifying_teammates') }} qt
    GROUP BY
        qt."constructorId", qt."driver1_id", qt."driver2_id"
)
SELECT
    at."delta_ms",
    at."num_races",
    at."driver1_id",
    at."driver2_id",
    d1.forename AS driver1_forename,
    d1.surname AS driver1_surname,
    d2.forename AS driver2_forename,
    d2.surname AS driver2_surname,
    c."name" as constructorName
FROM
    average_time at
JOIN
    {{ source('f1_analysis', 'drivers') }} d1 ON d1."driverId" = at."driver1_id"
JOIN
    {{ source('f1_analysis', 'drivers') }} d2 ON d2."driverId" = at."driver2_id"
JOIN 
    {{ source('f1_analysis', 'constructors') }} c on c."constructorId" = at."constructorId"