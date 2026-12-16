SELECT
  o.region,
  SUBSTR(t.transaction_date, 6, 2) AS txn_month,
  SUM(o.profit) AS total_profit
FROM orders AS o
INNER JOIN transactions AS t
  ON o.order_id % 100 = t.transaction_id % 100
GROUP BY o.region, SUBSTR(t.transaction_date, 6, 2)
ORDER BY total_profit DESC
LIMIT 1
