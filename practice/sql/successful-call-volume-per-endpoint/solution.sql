SELECT
  endpoint,
  successful_calls
FROM (
  SELECT
    endpoint,
    COUNT(IF(status = 200, 1, NULL)) AS successful_calls,
    COUNT(*) AS total_calls,
    MAX(COUNT(*)) OVER () AS max_calls
  FROM api_calls
  GROUP BY endpoint
) AS t
WHERE total_calls * 2 >= max_calls
ORDER BY successful_calls DESC, endpoint;
