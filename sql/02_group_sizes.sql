SELECT
    version,
    COUNT(*)                                            AS players,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2)  AS pct_of_total
FROM players
GROUP BY version
ORDER BY version;