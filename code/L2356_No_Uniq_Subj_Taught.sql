-- LeetCode 2356: Number of Unique Subjects Taught by Each Teacher
-- Difficulty: Easy (LeetCode)
-- Pattern: GROUP BY + COUNT(DISTINCT)
-- Concept: Distinct Counting
-- Approach: Group by teacher_id and count distinct subject_id values

SELECT teacher_id, COUNT(DISTINCT(subject_id)) AS cnt
FROM Teacher
GROUP BY teacher_id;