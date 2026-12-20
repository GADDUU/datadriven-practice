WITH reviewers AS (
  SELECT DISTINCT
    repo_name,
    reviewer
  FROM code_reviews
  WHERE reviewer IS NOT NULL
)

SELECT
  a.repo_name,
  a.reviewer AS first_engineer,
  b.reviewer AS second_engineer
FROM reviewers AS a
JOIN reviewers AS b
  ON a.repo_name = b.repo_name
    AND a.reviewer < b.reviewer
ORDER BY a.repo_name, first_engineer, second_engineer
