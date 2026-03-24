-- LeetCode 1789: Primary Department for Each Employee
-- Difficulty: Easy (LeetCode)
-- Pattern: Window Function + Filtering
-- Concept: Conditional Row Selection
-- Approach: Count departments per employee and keep the employees with only one department or the one marked as primary

WITH dept_count_tbl as
(SELECT employee_id, department_id, primary_flag,
        COUNT(*) OVER (PARTITION BY employee_id ) as dept_total
FROM Employee)
select  employee_id, department_id
FROM dept_count_tbl 
WHERE dept_total=1 
OR primary_flag='Y' ;