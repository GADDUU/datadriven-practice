SELECT
  TRIM(svc_name) AS svc_name,
  COUNT(IF(LOWER(status) = 'success', 1, NULL)) AS success_count,
  COUNT(IF(LOWER(status) = 'failed', 1, NULL)) AS failed_count,
  COUNT(IF(LOWER(status) = 'rolled_back', 1, NULL)) AS rolled_back_count
FROM deploy_logs
GROUP BY TRIM(svc_name)
ORDER BY svc_name ASC
