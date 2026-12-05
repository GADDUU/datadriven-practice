WITH ranked_flags AS (
  SELECT
    flag_name,
    owner,
    enabled,
    updated AS last_changed,
    ROW_NUMBER() OVER (
      PARTITION BY flag_name
      ORDER BY updated DESC, flag_id DESC
    ) AS rn
  FROM feat_flags
)

SELECT
  flag_name,
  owner,
  enabled,
  last_changed
FROM ranked_flags
WHERE rn = 1
ORDER BY last_changed DESC
