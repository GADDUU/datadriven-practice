WITH ranked_migrations AS (
  SELECT
    author,
    version,
    applied,
    ROW_NUMBER() OVER (
      PARTITION BY BINARY author
      ORDER BY applied DESC, migr_id DESC
    ) AS rnk
  FROM migrations
)

SELECT
  author,
  version,
  applied
FROM ranked_migrations
WHERE rnk = 1
ORDER BY author
