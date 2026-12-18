WITH monthly AS (
  SELECT
    user_id,
    YEAR(transaction_date) AS revenue_year,
    MONTH(transaction_date) AS revenue_month,
    SUM(total_amount) AS revenue
  FROM transactions
  GROUP BY user_id, YEAR(transaction_date), MONTH(transaction_date)
),
lagged AS (
  SELECT
    user_id,
    revenue_year,
    revenue_month,
    revenue,
    revenue_year * 12 + revenue_month AS month_idx,
    LAG(revenue_year * 12 + revenue_month, 1) OVER (
      PARTITION BY user_id
      ORDER BY revenue_year, revenue_month
    ) AS prev_month_idx,
    LAG(revenue, 1) OVER (
      PARTITION BY user_id
      ORDER BY revenue_year, revenue_month
    ) AS prev_revenue
  FROM monthly
)

SELECT
  user_id,
  revenue_year,
  revenue_month,
  revenue,
  revenue - CASE
    WHEN prev_month_idx = month_idx - 1 THEN prev_revenue
    ELSE 0
  END AS revenue_change
FROM lagged
ORDER BY user_id, revenue_year, revenue_month
