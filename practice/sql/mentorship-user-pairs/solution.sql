SELECT
  u1.user_id AS user_id_1,
  u2.user_id AS user_id_2
FROM users AS u1
INNER JOIN users AS u2
  ON u2.user_id > u1.user_id
  AND u1.account_status = u2.account_status
  AND u1.age_bucket <> u2.age_bucket
  AND YEAR(u1.signup_date) <> YEAR(u2.signup_date)
ORDER BY user_id_1, user_id_2
