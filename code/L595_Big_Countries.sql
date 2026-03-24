-- LeetCode 595: Big Countries
-- Difficulty: Easy (LeetCode)
-- Pattern: Filtering
-- Concept: Conditional Filtering
-- Approach: Filter countries where area or population meets threshold

SELECT name, population, area
FROM World
WHERE area>=3000000
OR population>= 25000000;