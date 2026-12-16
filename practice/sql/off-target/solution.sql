SELECT
  model_id,
  mdl_name,
  DATE(train_at) AS train_date,
  accuracy,
  ABS(accuracy - 0.95) AS accuracy_gap,
  NTILE(10) OVER(ORDER BY ABS(accuracy - 0.95) ASC, model_id ASC) AS tenth
FROM ml_models
WHERE DATE(train_at) BETWEEN '2026-01-01' AND '2026-04-04'
  AND accuracy IS NOT NULL
