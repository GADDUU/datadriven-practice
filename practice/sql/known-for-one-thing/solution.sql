WITH counts AS (
  SELECT
    creator_id,
    content_type,
    COUNT(*) AS n
  FROM content_items
  WHERE content_type IS NOT NULL
  GROUP BY creator_id, content_type
),
ranked AS (
  SELECT
    creator_id,
    content_type,
    RANK() OVER (PARTITION BY creator_id ORDER BY n DESC) AS rnk
  FROM counts
)
SELECT
  creator_id,
  content_type
FROM ranked
WHERE rnk = 1
ORDER BY creator_id, content_type;
