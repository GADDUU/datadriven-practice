WITH revenue AS (
  SELECT
    p.category AS category,
    p.product_name AS product_name,
    SUM(t.total_amount) AS product_revenue
  FROM products AS p
  INNER JOIN transactions AS t
    ON p.product_id = t.product_id
  GROUP BY p.category, p.product_name
),
ranked AS (
  SELECT
    *,
    ROW_NUMBER() OVER(PARTITION BY category ORDER BY product_revenue DESC) AS rnk
  FROM revenue  
)
  
SELECT
  category,
  product_name,
  product_revenue
FROM ranked
WHERE rnk = 1
