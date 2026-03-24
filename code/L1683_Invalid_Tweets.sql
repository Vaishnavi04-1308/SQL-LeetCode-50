-- LeetCode 1683: Invalid Tweets
-- Difficulty: Easy (LeetCode)
-- Pattern: Filtering
-- Concept: String Length Validation
-- Approach: Filter tweets where content length is greater than 15

SELECT tweet_id
FROM Tweets
WHERE LENGTH(content)>15;