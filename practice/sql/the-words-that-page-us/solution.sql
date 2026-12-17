SELECT
  c.channel,
  c.content,
  e.severity
FROM chat_msgs AS c
INNER JOIN err_tracks AS e
  ON YEAR(c.sent_at) = YEAR(e.first_at)
  AND MONTH(c.sent_at) = MONTH(e.first_at)
WHERE c.content REGEXP 'latency|down|back|pipeline'
