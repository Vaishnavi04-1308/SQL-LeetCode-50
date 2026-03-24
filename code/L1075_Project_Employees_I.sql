-- LeetCode 1075: Project Employees I
-- Difficulty: Easy (LeetCode)
-- Pattern: JOIN + GROUP BY
-- Concept: Aggregation
-- Approach: Join project and employee tables and calculate average experience per project

SELECT p.project_id, round(avg(e.experience_years),2) average_years
FROM Project p
INNER JOIN Employee e
ON p.employee_id=e.employee_id
GROUP BY p.project_id;