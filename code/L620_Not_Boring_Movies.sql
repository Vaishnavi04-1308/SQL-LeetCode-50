-- LeetCode 620: Not Boring Movies
-- Difficulty: Easy (LeetCode)
-- Pattern: Filtering + MOD
-- Concept: Conditional Filtering
-- Approach: Filter odd id rows and exclude rows with 'boring' description

SELECT id, movie, description,rating
FROM Cinema
WHERE MOD(id,2)=1
AND UPPER(description) NOT LIKE 'BORING'
ORDER BY rating DESC;