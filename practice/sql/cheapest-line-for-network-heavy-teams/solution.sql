SELECT
  LOWER(TRIM(team_name)) AS team_name,
  MIN(amount) AS amount
FROM cost_allocs
GROUP BY LOWER(TRIM(team_name))
HAVING SUM(
  CASE
    WHEN LOWER(TRIM(category)) = 'network' THEN amount
    ELSE 0
  END
) > SUM(
  CASE
    WHEN LOWER(TRIM(category)) = 'ml' THEN amount
    ELSE 0
  END
)
ORDER BY amount, team_name
