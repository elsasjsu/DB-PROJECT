WITH time_cte AS
(SELECT
    sessionId,
    ts
FROM {{ source('raw', 'session_timestamp') }}
WHERE sessionId IS NOT NULL)
SELECT * FROM time_cte

