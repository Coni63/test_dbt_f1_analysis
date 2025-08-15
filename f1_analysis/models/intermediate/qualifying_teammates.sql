{{ config(materialized='view', schema = 'staging') }}

WITH RankedTimes AS (
    SELECT
        q."raceId",
        q."constructorId",
        q."driverId",
        q."best_time_ms",
        ROW_NUMBER() OVER (PARTITION BY q."raceId", q."constructorId" ORDER BY q."best_time_ms") AS team_position
    FROM
        {{ ref('qualifying_best_time') }} q
)
SELECT
    t1."raceId",
    t1."constructorId",
    t1."driverId" AS driver1_id,
    t1."best_time_ms" AS driver1_time,
    t2."driverId" AS driver2_id,
    t2."best_time_ms" AS driver2_time,
    (t2.best_time_ms - t1.best_time_ms) AS delta_ms
FROM
    RankedTimes AS t1
LEFT JOIN
    RankedTimes AS t2 ON t1."raceId" = t2."raceId" AND t1."constructorId" = t2."constructorId" AND t2."team_position" = 2
WHERE
    t1."team_position" = 1
ORDER BY
    t1."raceId", t1."constructorId"