SELECT
  month,
  monthly_revenue,
  CAST(
    TRUNCATE(
      AVG(monthly_revenue) OVER (
        ORDER BY month
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
      ),
      0
    )
    AS SIGNED
  ) AS cumulative_avg
FROM (
  SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS month,
    SUM(total_amount) AS monthly_revenue
  FROM transactions
  WHERE transaction_date >= '2026-01-01'
    AND transaction_date < '2027-01-01'
  GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
) AS t
ORDER BY month
