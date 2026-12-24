SELECT
  mdl_name,
  accuracy,
  train_at,
  ROUND(UNIX_TIMESTAMP(train_at) / 86400, 3) AS training_days,
  ROUND(
    accuracy / (
      UNIX_TIMESTAMP(train_at) / 86400
    ) * 1000000,
    3
  ) AS accuracy_per_million_days
FROM ml_models
WHERE train_at IS NOT NULL
  AND accuracy IS NOT NULL
  AND UNIX_TIMESTAMP(train_at) > 0
ORDER BY accuracy / (
  UNIX_TIMESTAMP(train_at) / 86400
), mdl_name
LIMIT 3
