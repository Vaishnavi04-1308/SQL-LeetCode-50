-- LeetCode 180: Consecutive Numbers
-- Difficulty: Medium (LeetCode)
-- Pattern: Window Function (LEAD)
-- Concept: Sequential Comparison
-- Approach: Use LEAD to fetch next two rows and check if all three values are equal

WITH lead_tbl AS
    (SELECT num, 
        lead(num) OVER (ORDER by id) as second,
        lead(num,2) OVER (ORDER BY id) as third
    FROM logs)
SELECT DISTINCT num as ConsecutiveNums 
FROM lead_tbl
WHERE num=second and second=third; 