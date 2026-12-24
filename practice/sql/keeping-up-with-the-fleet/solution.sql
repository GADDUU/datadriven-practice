WITH server_avg AS (
  SELECT
    server_name,
    AVG(1.0 * response_time_ms) AS avg_ms
  FROM server_logs
  WHERE response_time_ms IS NOT NULL
  GROUP BY server_name
),
ranked AS (
  SELECT
    server_name,
    avg_ms,
    ROW_NUMBER() OVER (ORDER BY avg_ms ASC, server_name) AS rn
  FROM server_avg
)
SELECT
  ABS(
    (SELECT avg_ms FROM server_avg WHERE server_name = 'web-prod-01')
    - (SELECT avg_ms FROM ranked WHERE rn = 10)
  ) AS latency_gap_ms;
