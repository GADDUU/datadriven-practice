SELECT
  LPAD(WEEK(transaction_date, 5), 2, '0') AS week_num,
  CAST(TRUNCATE(
    SUM(CASE WHEN WEEKDAY(transaction_date) = 0 THEN total_amount ELSE 0 END)
    * 100 / SUM(total_amount), 0
  ) AS SIGNED) AS monday_pct,
  CAST(TRUNCATE(
    SUM(CASE WHEN WEEKDAY(transaction_date) = 6 THEN total_amount ELSE 0 END)
    * 100 / SUM(total_amount), 0
  ) AS SIGNED) AS sunday_pct
FROM transactions
GROUP BY week_num
ORDER BY week_num;
