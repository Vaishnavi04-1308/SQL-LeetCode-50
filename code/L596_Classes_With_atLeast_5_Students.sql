-- LeetCode 596: Classes With at Least 5 Students
-- Difficulty: Easy (LeetCode)
-- Pattern: GROUP BY + HAVING
-- Concept: Aggregation Filtering
-- Approach: Group by class and filter classes having at least 5 students

SELECT class
FROM Courses
GROUP BY class
HAVING count(distinct student)>=5;