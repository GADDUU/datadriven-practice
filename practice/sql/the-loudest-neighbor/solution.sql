WITH ranked AS (
  SELECT
    nspace,
    pod_name,
    mem_used,
    ROW_NUMBER() OVER (
      PARTITION BY nspace
      ORDER BY mem_used ASC, pod_name ASC
    ) AS rn
  FROM k8s_pods
  WHERE mem_used IS NOT NULL
)
SELECT
  nspace,
  pod_name,
  mem_used
FROM ranked
WHERE rn = 1
ORDER BY nspace;
