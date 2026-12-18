SELECT
  platform,
  ROUND(COUNT(IF(opened = 1, 1, NULL)) / COUNT(*), 2) AS confirmation_rate,
  ROUND(COUNT(IF(opened = 0, 1, NULL)) / COUNT(*), 2) AS ignored_rate
FROM push_notifs_2fa
WHERE status = 'delivered'
GROUP BY platform
