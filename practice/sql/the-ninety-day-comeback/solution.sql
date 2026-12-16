WITH first_s AS (
  SELECT
    user_id,
    DATE(MIN(session_start)) AS first_date
  FROM user_sessions
  GROUP BY user_id
),
retained AS (
  SELECT DISTINCT
    f.user_id
  FROM first_s AS f
  JOIN user_sessions AS s
    ON s.user_id = f.user_id
  WHERE DATE(s.session_start) > f.first_date
    AND DATE(s.session_start) <= DATE_ADD(f.first_date, INTERVAL 90 DAY)
)

SELECT
  CAST(
    (
      SELECT
        COUNT(*)
      FROM retained
    )
    AS DOUBLE
  ) / (
    SELECT
      COUNT(*)
    FROM first_s
  ) AS retention_rate
