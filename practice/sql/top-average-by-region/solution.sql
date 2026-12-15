SELECT
  p.category,
  AVG(t.total_amount) AS avg_amount
FROM transactions AS t
INNER JOIN products AS p
  ON t.product_id = p.product_id
GROUP BY p.category
ORDER BY avg_amount DESC
LIMIT 3
