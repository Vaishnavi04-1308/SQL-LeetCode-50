-- LeetCode 176: Second Highest Salary
-- Difficulty: Medium (LeetCode)
-- Pattern: Window Function (DENSE_RANK)
-- Concept: Ranking
-- Approach: Rank salaries in descending order and return rank = 2

SELECT MAX(salary) as SecondHighestSalary
FROM (SELECT id, salary, 
        DENSE_RANK() OVER(ORDER BY salary DESC) as rnk
    FROM Employee)
WHERE rnk=2;