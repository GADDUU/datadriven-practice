SELECT
  p.product_id,
  p.product_name
FROM products AS p
WHERE p.in_stock = TRUE
  OR EXISTS (
    SELECT
      1
    FROM transactions AS t
    WHERE t.product_id = p.product_id
      AND t.transaction_date >= CURRENT_DATE - INTERVAL '7 days'
  )
