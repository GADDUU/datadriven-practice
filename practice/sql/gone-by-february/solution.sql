SELECT DISTINCT
  t.user_id
FROM user_sessions AS t
WHERE t.session_start >= '2025-11-01'
  AND t.session_start < '2026-02-01'
  AND NOT EXISTS (
    SELECT
      1
    FROM user_sessions AS s
    WHERE s.user_id = t.user_id
      AND s.session_start >= '2026-02-01'
      AND s.session_start < '2026-03-01'
  )
