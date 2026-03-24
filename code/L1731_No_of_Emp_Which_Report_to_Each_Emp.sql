-- LeetCode 1731: The Number of Employees Which Report to Each Employee
-- Difficulty: Easy (LeetCode)
-- Pattern: Self Join + GROUP BY
-- Concept: Hierarchical Aggregation
-- Approach: Join employees with their managers and calculate report count and average age

SELECT m.employee_id, m.name, 
    count(e.employee_id) as reports_count, ROUND(avg(e.age)) as average_age
FROM
Employees m LEFT JOIN Employees e
ON e.reports_to=m.employee_id
GROUP BY m.employee_id, m.name
HAVING count(e.employee_id)>0
ORDER BY m.employee_id, m.name;