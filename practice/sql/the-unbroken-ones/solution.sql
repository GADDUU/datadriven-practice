SELECT
  *
FROM content_views
WHERE user_id IS NOT NULL
  AND device_id IS NOT NULL
  AND watch_seconds IS NOT NULL
