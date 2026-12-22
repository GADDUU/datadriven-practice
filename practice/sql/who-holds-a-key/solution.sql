SELECT
  e.employee_id AS employee_id,
  e.emp_name AS emp_name,
  e.department AS department,
  u.email AS email,
  u.account_status AS account_status
FROM employees AS e
INNER JOIN users AS u
  ON e.user_id = u.user_id
