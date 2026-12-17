WITH cnt_users AS (
  SELECT
    country,
    COUNT(customer_id) AS cnt
  FROM customers
  GROUP BY country
)
  
SELECT
  country,
  ROUND(cnt * 100 / SUM(cnt) OVER(), 1) AS share_pct
FROM cnt_users
