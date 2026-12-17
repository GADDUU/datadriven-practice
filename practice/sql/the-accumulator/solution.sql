WITH CTE AS (
  SELECT
    bill_date,
    SUM(amount) AS daily_spend
  FROM cloud_costs
  GROUP BY bill_date
  ORDER BY bill_date
)
  
SELECT
  bill_date,
  daily_spend,
  SUM(daily_spend) OVER(ORDER BY bill_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_spend
FROM CTE
