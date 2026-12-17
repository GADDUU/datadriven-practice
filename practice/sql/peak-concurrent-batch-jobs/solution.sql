WITH events AS (
  SELECT
    started AS ts,
    1 AS delta
  FROM batch_jobs
  
  UNION ALL
    
  SELECT
    ended AS ts,
    -1 AS delta
  FROM batch_jobs
  WHERE ended IS NOT NULL
),
running AS (
  SELECT
    ts,
    delta,
    SUM(delta) OVER(ORDER BY ts, delta ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS concurrent
  FROM events  
)
  
SELECT
  MAX(concurrent) AS max_concurrent_jobs
FROM running
