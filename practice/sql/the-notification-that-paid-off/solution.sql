WITH base AS (
  SELECT
    user_id,
    product_id,
    DATE(transaction_date) AS buy_date,
    MIN(DATE(transaction_date)) OVER (PARTITION BY user_id) AS first_day,
    MIN(DATE(transaction_date)) OVER (PARTITION BY user_id, product_id) AS product_first_day
  FROM transactions
  WHERE user_id IS NOT NULL
),
flagged AS (
  SELECT
    *,
    MAX(product_id IS NULL AND buy_date = first_day)
      OVER (PARTITION BY user_id) AS unknown_basket
  FROM base
)
SELECT
  COUNT(DISTINCT user_id) AS converted_users,
  COUNT(*) AS new_purchases
FROM flagged
WHERE unknown_basket = 0
  AND product_id IS NOT NULL
  AND product_first_day > first_day
  AND buy_date <= DATE_ADD(first_day, INTERVAL 1 YEAR);
