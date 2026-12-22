SELECT
  department,
  high_earner_count
FROM (
  SELECT
    department,
    COUNT(IF(salary > 100000, 1, NULL)) AS high_earner_count,
    DENSE_RANK() OVER (
      ORDER BY COUNT(IF(salary > 100000, 1, NULL)) DESC
    ) AS rnk
  FROM employees
  GROUP BY department
) AS t
WHERE rnk = 1
ORDER BY department;
