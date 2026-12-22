SELECT
  SUM(total_amount),
  COUNT(DISTINCT user_id)
FROM transactions
