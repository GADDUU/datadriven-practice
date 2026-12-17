WITH api_filter AS (
  SELECT
    call_id,
    status,
    CASE 
      WHEN EXTRACT (HOUR FROM call_time) < 12 THEN 'Morning'
      WHEN EXTRACT (HOUR FROM call_time) <= 15 THEN 'Early Afternoon'
      ELSE 'Late Afternoon'
    END AS time_segment
  FROM api_calls
  WHERE err_msg IS NOT NULL
),
segmented AS (
  SELECT
    status,
    time_segment,
    COUNT(*) AS call_count,
    CASE 
      WHEN time_segment = 'Morning' THEN COUNT(*) * 1.0 / 12
      WHEN time_segment = 'Early Afternoon' THEN COUNT(*) * 1.0 / 4
      ELSE COUNT(*) * 1.0 / 8
    END AS failures_per_hour
  FROM api_filter
  GROUP BY status, time_segment  
),
ranked AS (
  SELECT
    status,
    time_segment,
    call_count,
    failures_per_hour,
    DENSE_RANK() OVER (
      ORDER BY failures_per_hour DESC
    ) AS rate_rank
  FROM segmented
)
  
SELECT
  status,
  time_segment,
  call_count,
  failures_per_hour
FROM ranked 
WHERE rate_rank <= 4
