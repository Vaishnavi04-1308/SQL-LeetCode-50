-- LeetCode 570: Managers with at Least 5 Direct Reports
-- Difficulty: Medium (LeetCode)
-- Pattern: Self Join + GROUP BY
-- Concept: Hierarchical Data
-- Approach: Join employees with their managers and group by manager id.
--           Count direct reports and filter managers having count >= 5.

SELECT m.name
FROM Employee m 
INNER JOIN Employee e
ON e.managerId=m.id
group by m.id, m.name
having (count(e.id))>4;