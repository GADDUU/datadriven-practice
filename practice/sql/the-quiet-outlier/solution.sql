SELECT MAX(latency) AS latency
FROM (
  SELECT latency
  FROM api_calls
  WHERE latency IS NOT NULL
  GROUP BY latency
  HAVING COUNT(*) > 1 AND COUNT(*) < 3
) t;
