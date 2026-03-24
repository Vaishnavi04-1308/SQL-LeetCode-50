-- LeetCode 197: Rising Temperature
-- Difficulty: Easy (LeetCode)
-- Pattern: Self Join
-- Concept: Date Comparison
-- Approach: Join table with previous day using date difference and compare temperatures

select w1.id
FROM Weather w1
INNER JOIN Weather w2
ON w2.recordDate=w1.recordDate-1
AND w1.temperature> w2.temperature;
