-- LeetCode 1378: Replace Employee ID With Unique Identifier
-- Difficulty: Easy (LeetCode)
-- Pattern: LEFT JOIN
-- Concept: Data Mapping
-- Approach: Join employees with unique id table to map ids to names

SELECT unqid.unique_id, emp.name
FROM Employees emp
LEFT JOIN EmployeeUNI unqid
ON emp.id=unqid.id;