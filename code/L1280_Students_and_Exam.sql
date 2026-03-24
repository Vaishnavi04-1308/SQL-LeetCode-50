-- LeetCode 1280: Students and Examinations
-- Difficulty: Easy (LeetCode)
-- Pattern: CROSS JOIN + LEFT JOIN + Aggregation
-- Concept: Data Expansion
-- Approach: Generate every student-subject combination and count matching exam records using LEFT JOIN

WITH exam as
    (SELECT student_id, subject_name, count (*) as attended_exams
    FROM Examinations
    GROUP BY student_id, subject_name),
Student_subj_tbl AS
    (SELECT st.student_id, st.student_name, su.subject_name
    FROM Students st
    CROSS JOIN Subjects su)
SELECT s.student_id, s.student_name, 
        s.subject_name, NVL(e.attended_exams,0) attended_exams
FROM Student_subj_tbl s
LEFT JOIN exam e
ON s.student_id =e.student_id
AND s.subject_name=e.subject_name
ORDER BY  s.student_id, s.subject_name;