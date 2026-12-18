SELECT
  repo_name,
  COUNT(*) AS commit_count,
  RANK() OVER(ORDER BY COUNT(*) DESC) AS standing
FROM ci_builds
WHERE trigger <> 'pull_request'
GROUP BY repo_name
ORDER BY commit_count DESC, repo_name
LIMIT 4
