-- LeetCode 619: Biggest Single Number
-- Difficulty: Easy (LeetCode)
-- Pattern: GROUP BY + HAVING + Aggregation
-- Concept: Filtering Unique Values
-- Approach: Filter numbers with count = 1 and return maximum value

SELECT MAX(num) as num from
(SELECT num
FROM MyNumbers
GROUP BY num
HAVING COUNT(*)=1);




