WITH electronic_txn AS (
  SELECT
    t.user_id
  FROM transactions AS t
  INNER JOIN products AS p
    ON t.product_id = p.product_id
  GROUP BY t.user_id
  HAVING COUNT(IF(p.category = 'Electronics', 1, NULL)) > 0
)
    
SELECT
  AVG(cnt) AS avg_page_views
FROM (
  SELECT
    t.user_id,
    COUNT(p.page_url) AS cnt
  FROM electronic_txn AS t
  INNER JOIN page_views AS p
    ON t.user_id = p.user_id
  GROUP BY t.user_id
) AS t
