-- SQL Advent Calendar - Day 24
-- Title: New Year Goals - User Type Analysis
-- Difficulty: hard
--
-- Question:
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--

-- Table Schema:
-- Table: user_goals
--   user_id: INT
--   user_type: VARCHAR
--   goal_id: INT
--   goal_status: VARCHAR
--

-- My Solution:

with users AS
  (SELECT count( user_id) as total_user,
  user_type, goal_status
FROM user_goals 
  WHERE goal_status='Completed'
GROUP BY user_type, user_id)
,
avg_user AS
( SELECT avg( total_user) AS avg_user, 
  user_type, goal_status
FROM users 
GROUP BY user_type)

SELECT avg_user , user_type, count( goal_status)
  FROM avg_user 
GROUP by user_type;
