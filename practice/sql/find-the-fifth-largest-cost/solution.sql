WITH ranked AS (
  SELECT
    *,
    DENSE_RANK() OVER(ORDER BY amount DESC) AS rnk
  FROM cloud_costs
)
  
SELECT
  cost_id,
  provider,
  svc_name,
  region,
  amount,
  acct_id,
  bill_date
FROM ranked
WHERE rnk <= 5
