SELECT
  u1.user_id AS user_id,
  u1.session_id AS session_id_1,
  u2.session_id AS session_id_2,
  u1.session_start AS start_1,
  u2.session_start AS start_2
FROM user_sessions AS u1
INNER JOIN user_sessions AS u2
  ON u1.user_id = u2.user_id
  AND u1.session_id < u2.session_id
WHERE u1.session_start < TIMESTAMPADD(SECOND, u2.session_duration_sec, u2.session_start)
  AND u2.session_start < TIMESTAMPADD(SECOND, u1.session_duration_sec, u1.session_start)
ORDER BY user_id, session_id_1, session_id_2;
