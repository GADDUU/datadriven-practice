SELECT
  svc_name,
  checked,
  LAG(checked) OVER(ORDER BY checked) AS prev_checked,
  TIMESTAMPDIFF(
    SECOND,
    LAG(checked) OVER (ORDER BY checked),
    checked
  ) / 86400 AS days_diff
FROM svc_health
WHERE svc_name IN (
  SELECT
    svc_name
  FROM svc_health
  ORDER BY uptime DESC
  LIMIT 1
)
