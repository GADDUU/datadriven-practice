WITH monthly AS (
  SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS month,
    SUM(total_amount) AS revenue
  FROM transactions 
  GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
),
prev AS (
  SELECT
    month,
    revenue,
    LAG(revenue) OVER(ORDER BY month) AS prev_revenue
  FROM monthly
)
  
SELECT
  month,
  ROUND(revenue / 1000, 2) AS revenue_thousands,
  CAST(TRUNCATE(revenue * 100.0 / NULLIF(prev_revenue, 0) - 100, 0) AS SIGNED) AS pct_change,
  CASE 
    WHEN TRUNCATE(revenue * 100.0 / NULLIF(prev_revenue, 0) - 100, 0) <= -10 THEN 'ALERT'
    ELSE NULL
  END AS alert
FROM prev
