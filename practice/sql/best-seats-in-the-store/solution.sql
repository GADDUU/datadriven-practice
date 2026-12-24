WITH ranked_sales AS (
SELECT
  p.category,
  p.product_name,
  SUM(t.total_amount) AS total_sales,
  ROW_NUMBER() OVER(PARTITION BY p.category ORDER BY SUM(t.total_amount) DESC) AS rnk
FROM products AS p
INNER JOIN transactions AS t
  ON p.product_id = t.product_id
GROUP BY p.category, p.product_name
)

SELECT
  category,
  product_name,
  total_sales
FROM ranked_sales
WHERE rnk <= 5
