SELECT
  svc_name,
  ROUND(
    COUNT(IF(LOWER(status) IN ('failed', 'rolled_back'), 1, NULL)) * 100.0
    / COUNT(NULLIF(LOWER(status), 'in_progress')),
    2
  ) AS failure_pct,
  ROUND(
    SUM(IF(LOWER(status) IN ('failed', 'rolled_back'), dur_secs, 0)) * 100.0
    / SUM(dur_secs),
    2
  ) AS failure_time_pct
FROM deploy_logs
GROUP BY BINARY svc_name
ORDER BY BINARY svc_name;
