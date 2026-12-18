WITH cohort AS (
  SELECT user_id
  FROM users
  WHERE signup_date >= '2024-01-01'
    AND signup_date <  '2026-01-01'
),
per_user AS (
  SELECT
    s.user_id,
    COUNT(*) AS session_count
  FROM user_sessions s
  JOIN cohort c ON c.user_id = s.user_id
  WHERE s.session_start >= '2026-01-01'
    AND s.session_start <  '2027-01-01'
  GROUP BY s.user_id
)
SELECT
  session_count,
  COUNT(*) AS user_count
FROM per_user
GROUP BY session_count
ORDER BY session_count ASC;
