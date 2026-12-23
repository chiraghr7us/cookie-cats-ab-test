SELECT
    version,
    COUNT(*)                                        AS players,
    SUM(CAST(retention_1 AS INT))                   AS retained_day1,
    SUM(CAST(retention_7 AS INT))                   AS retained_day7,
    ROUND(100.0 * AVG(CAST(retention_1 AS INT)), 2) AS day1_pct,
    ROUND(100.0 * AVG(CAST(retention_7 AS INT)), 2) AS day7_pct
FROM players
GROUP BY version
ORDER BY version;