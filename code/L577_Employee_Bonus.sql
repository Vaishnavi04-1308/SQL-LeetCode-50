-- LeetCode 577: Employee Bonus
-- Difficulty: Easy (LeetCode)
-- Pattern: LEFT JOIN + Filtering
-- Concept: NULL Handling
-- Approach: Use LEFT JOIN to include all employees and bring bonus details.
--           Filter rows where bonus < 1000 or bonus is NULL.

SELECT e.name, b.bonus
FROM Employee e
LEFT JOIN Bonus b
    ON e.empId=b.empId
WHERE b.bonus <1000
OR b.bonus is null;