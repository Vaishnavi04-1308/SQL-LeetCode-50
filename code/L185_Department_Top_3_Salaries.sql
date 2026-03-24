-- LeetCode 185: Department Top Three Salaries
-- Difficulty: Hard (LeetCode)
-- Pattern: Window Function (DENSE_RANK + PARTITION)
-- Concept: Top N per Group
-- Approach: Use DENSE_RANK partitioned by department and filter ranks <= 3

WITH rnk_tbl AS 
    (SELECT id, name as Employee, salary, departmentId,
        DENSE_RANK() OVER (PARTITION BY departmentId ORDER BY salary DESC) as rnk
    FROM Employee)
SELECT d.name as Department, r.Employee, r.salary
FROM rnk_tbl r 
INNER JOIN Department d
ON r.departmentId=d.id
WHERE rnk<=3;