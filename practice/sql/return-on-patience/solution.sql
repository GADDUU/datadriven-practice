SELECT
  endpoint,
  COUNT(call_id) As call_count,
  ROUND(COUNT(IF(status = 200, 1, NULL)) * 1.0 / COUNT(call_id), 3) AS success_rate,
  AVG(latency) AS avg_latency,
  ROUND(COUNT(IF(status = 200, 1, NULL)) * 1.0 / AVG(latency), 3) AS efficiency_ratio
FROM api_calls
GROUP BY endpoint
HAVING COUNT(call_id) >= 5
ORDER BY efficiency_ratio DESC
