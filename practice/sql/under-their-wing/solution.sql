SELECT
  e.manager_id,
  SUM(t.total_amount) * 1.0 / SUM(t.quantity) AS avg_payment_per_item
FROM employees AS e
INNER JOIN transactions AS t
  ON e.user_id = t.user_id
WHERE e.manager_id IS NOT NULL
GROUP BY e.manager_id
ORDER BY avg_payment_per_item DESC
LIMIT 3
