-- LeetCode 1978: Employees Whose Manager Left the Company
-- Difficulty: Easy (LeetCode)
-- Pattern: NOT EXISTS
-- Concept: Missing Reference Detection
-- Approach: Filter employees whose manager_id does not exist in the employees table

SELECT e.employee_id
FROM Employees e 
WHERE e.manager_id is not null
AND e.salary< 30000
AND NOT EXISTS 
(SELECT 1 FROM Employees m WHERE e.manager_id =m.employee_id);
ORDER BY e.employee_id;


/*
SELECT e.employee_id
FROM Employees e
LEFT JOIN Employees m
  ON m.employee_id = e.manager_id
WHERE e.manager_id IS NOT NULL
  AND e.salary < 30000
  AND m.employee_id IS NULL
ORDER BY 1;
*/


