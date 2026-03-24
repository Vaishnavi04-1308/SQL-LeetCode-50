-- LeetCode 584: Find Customer Referee
-- Difficulty: Easy (LeetCode)
-- Pattern: Filtering with NULL handling
-- Concept: Conditional Filtering
-- Approach: Filter customers where referee_id is not equal to 2.
--           Include NULL referee_id values using OR condition.

SELECT name
FROM Customer
WHERE referee_id <> 2
OR referee_id is null;