SELECT
  endpoint,
  CHAR_LENGTH(TRIM(BOTH '/' FROM endpoint)) AS trimmed_len,
  CHAR_LENGTH(TRIM(BOTH '/' FROM endpoint)) - CHAR_LENGTH(REPLACE(TRIM(BOTH '/' FROM endpoint),  '/',  '')) + 1 AS word_count
FROM(SELECT DISTINCT endpoint COLLATE utf8mb4_0900_bin AS endpoint FROM api_calls) t
ORDER BY endpoint ;
