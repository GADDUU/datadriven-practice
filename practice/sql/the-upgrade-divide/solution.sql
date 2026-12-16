SELECT
  u.age_bucket,
  COUNT(DISTINCT
    IF(
      d.os_name IN ('iOS', 'Android')
      AND SUBSTR(d.os_version, 1, 2) IN ('16', '17', '18'),
      u.user_id,
      NULL
    )
  ) AS upgraded_users,
  COUNT(DISTINCT u.user_id) AS total_users
FROM users AS u
INNER JOIN user_sessions AS us
  ON u.user_id = us.user_id
LEFT JOIN devices AS d
  ON us.device_id = d.device_id
WHERE u.age_bucket IS NOT NULL
GROUP BY u.age_bucket
