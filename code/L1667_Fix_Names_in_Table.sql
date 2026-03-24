-- LeetCode 1667: Fix Names in a Table
-- Difficulty: Easy (LeetCode)
-- Pattern: String Functions
-- Concept: String Formatting
-- Approach: Convert first character to uppercase and remaining characters to lowercase

SELECT user_id, UPPER(SUBSTR(name,1,1))||LOWER(SUBSTR(name,2)) AS name
FROM Users
ORDER BY user_id;
