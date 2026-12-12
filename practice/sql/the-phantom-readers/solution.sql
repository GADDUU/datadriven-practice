SELECT
  u.user_id,
  u.username,
  u.email,
  rv.total_views
FROM (
  SELECT
    user_id,
    COUNT(*) AS total_views
  FROM page_views
  WHERE viewed_at >= CURRENT_TIMESTAMP - INTERVAL '60 days'
  GROUP BY user_id
  HAVING COUNT(*) > 10
) AS rv
JOIN users AS u
  ON u.user_id = rv.user_id
WHERE NOT EXISTS (
  SELECT
    1
  FROM transactions AS t
  WHERE t.user_id = rv.user_id
)
ORDER BY rv.total_views DESC, u.username
