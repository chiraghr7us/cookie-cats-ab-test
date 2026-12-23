WITH labeled AS (
    SELECT
        *,
        CASE WHEN sum_gamerounds >= 29
             THEN 'could have reached a gate'
             ELSE 'never reached a gate' END AS exposure
    FROM players
)
SELECT
    exposure,
    version,
    COUNT(*)                                        AS players,
    SUM(CAST(retention_7 AS INT))                   AS retained_day7,
    ROUND(100.0 * AVG(CAST(retention_7 AS INT)), 2) AS day7_pct
FROM labeled
GROUP BY exposure, version
ORDER BY exposure, version;