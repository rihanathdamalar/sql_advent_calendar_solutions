-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH messages_sent AS
  (SELECT u.user_id, u.user_name,strftime('%Y-%m-%d',m.sent_at) AS dates, COUNT ( m.message_id) AS mess_count
  FROM npn_messages m join npn_users u 
ON user_id=sender_id
GROUP BY u.user_id, strftime('%Y-%m-%d',m.sent_at))
SELECT * 
  FROM(
SELECT
        user_id,user_name,
        dates,
        mess_count,
        RANK() OVER (
            PARTITION BY dates 
            ORDER BY mess_count DESC
        ) AS rnk
    FROM messages_sent
  )
WHERE rnk=1;
