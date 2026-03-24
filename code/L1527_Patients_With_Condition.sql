-- LeetCode 1527: Patients With a Condition
-- Difficulty: Easy (LeetCode)
-- Pattern: LIKE Filtering
-- Concept: String Matching
-- Approach: Filter rows where condition contains 'DIAB1' as a word using LIKE patterns

SELECT patient_id, patient_name, conditions
FROM Patients
WHERE conditions LIKE 'DIAB1%'
OR conditions LIKE '% DIAB1%';