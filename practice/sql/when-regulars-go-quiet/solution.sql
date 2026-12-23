WITH prev_transactions AS (
  SELECT
    user_id,
    transaction_date,
    LAG(transaction_date) OVER(PARTITION BY user_id ORDER BY transaction_date) AS prev_txn
  FROM transactions
),
flaged AS (
  SELECT
    user_id,
    CASE 
      WHEN DATEDIFF(transaction_date, prev_txn) BETWEEN 65 AND 80 THEN 1
      ELSE 0
    END AS flag
  FROM prev_transactions  
)
  
SELECT DISTINCT
  user_id
FROM flaged
WHERE flag = 1
