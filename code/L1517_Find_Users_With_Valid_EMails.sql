-- LeetCode 1517: Find Users With Valid Emails
-- Difficulty: Easy (LeetCode)
-- Pattern: REGEXP_LIKE
-- Concept: String Validation
-- Approach: Use regex pattern to filter valid email formats

select user_id, name, mail
from users
where regexp_like(mail, '^[A-Za-z][A-Za-z0-9_.-]*@leetcode\.com$');