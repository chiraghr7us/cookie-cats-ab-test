SELECT
    COUNT(*)                                         AS total_rows,
    COUNT(DISTINCT userid)                           AS unique_players,
    COUNT(*) FILTER (WHERE version IS NULL
        OR sum_gamerounds IS NULL
        OR retention_1 IS NULL
        OR retention_7 IS NULL)                      AS rows_with_nulls,
    COUNT(*) FILTER (WHERE sum_gamerounds = 0)       AS never_played,
    MEDIAN(sum_gamerounds)                           AS median_rounds,
    MAX(sum_gamerounds)                              AS max_rounds
FROM players;