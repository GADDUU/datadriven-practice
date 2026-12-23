SELECT
  DENSE_RANK() OVER (
    ORDER BY reply_count DESC
  ) AS standing,
  sender_id,
  reply_count
FROM (
  SELECT
    sender_id,
    COUNT(reply_to) AS reply_count
  FROM chat_msgs
  GROUP BY sender_id
) AS t
