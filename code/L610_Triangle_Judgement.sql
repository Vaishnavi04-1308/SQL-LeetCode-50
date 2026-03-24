-- LeetCode 610: Triangle Judgement
-- Difficulty: Easy (LeetCode)
-- Pattern: CASE 
-- Concept: Conditional Logic
-- Approach: Use CASE to validate triangle inequality conditions

SELECT x,y,z, (CASE
                WHEN (x+y>z) and (x+z>y) and (y+z>x) THEN  'Yes'
                ELSE 'No'
                END ) AS triangle
FROM Triangle;