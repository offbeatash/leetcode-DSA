SELECT
    ip,
    COUNT(*) AS invalid_count
FROM logs
WHERE
    LEN(ip) - LEN(REPLACE(ip, '.', '')) <> 3
    OR EXISTS (
        SELECT 1
        FROM STRING_SPLIT(ip, '.') s
        WHERE
            TRY_CAST(s.value AS INT) IS NULL
            OR TRY_CAST(s.value AS INT) > 255
            OR LEN(s.value) > 3
            OR (LEN(s.value) > 1 AND LEFT(s.value, 1) = '0')
            OR LEN(s.value) = 0
    )
GROUP BY ip
ORDER BY
    invalid_count DESC,
    ip DESC;