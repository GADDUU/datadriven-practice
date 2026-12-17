SELECT
  DATE(pv.viewed_at) AS view_date,
  SUM(LOWER(TRIM(u.account_status)) = 'inactive') AS inactive_views,
  SUM(LOWER(TRIM(u.account_status)) = 'suspended') AS suspended_views
FROM page_views AS pv
INNER JOIN users AS u
  ON u.user_id = pv.user_id
WHERE LOWER(TRIM(u.account_status)) IN ('active', 'inactive', 'suspended')
GROUP BY DATE(pv.viewed_at)
HAVING SUM(
  LOWER(TRIM(u.account_status)) IN ('inactive', 'suspended')
) * 2 > COUNT(*)
ORDER BY view_date
