WITH daily_svc AS (
  SELECT
    bill_date AS bill_day,
    svc_name,
    SUM(amount) AS svc_amount,
    SUM(SUM(amount)) OVER (
      PARTITION BY bill_date
    ) AS day_amount
  FROM cloud_costs
  WHERE acct_id IS NOT NULL
  GROUP BY bill_date, svc_name
),
ranked_bill AS (
  SELECT
    *,
    ROW_NUMBER() OVER (
      PARTITION BY bill_day
      ORDER BY svc_amount DESC, svc_name
    ) AS rnk
  FROM daily_svc
),
shifted AS (
  SELECT
    bill_day,
    LAG(bill_day, 1) OVER (
      ORDER BY bill_day
    ) AS prior_day,
    LAG(svc_name, 1) OVER (
      ORDER BY bill_day
    ) AS svc_name,
    LAG(svc_amount, 1) OVER (
      ORDER BY bill_day
    ) AS total_amount,
    LAG(day_amount, 1) OVER (
      ORDER BY bill_day
    ) AS prior_day_total
  FROM ranked_bill
  WHERE rnk = 1
)

SELECT
  bill_day,
  svc_name,
  total_amount,
  prior_day_total
FROM shifted
WHERE prior_day IS NOT NULL
ORDER BY bill_day
