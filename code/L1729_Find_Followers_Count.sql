-- LeetCode 1729: Find Followers Count
-- Difficulty: Easy (LeetCode)
-- Pattern: GROUP BY + Aggregation
-- Concept: Counting Records
-- Approach: Group by user_id and count follower_id to get total followers

SELECT user_id, COUNT(follower_id) AS followers_count
FROM Followers
GROUP BY user_id
ORDER BY user_id;