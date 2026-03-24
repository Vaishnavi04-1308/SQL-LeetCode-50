-- LeetCode 196: Delete Duplicate Emails
-- Difficulty: Easy (LeetCode)
-- Pattern: Window Function (ROW_NUMBER)
-- Concept: Deduplication
-- Approach: Use ROW_NUMBER partitioned by email and delete rows with rank > 1

DELETE FROM person
WHERE id in (
        SELECT id FROM (
                SELECT id,
                        ROW_NUMBER() OVER( PARTITION BY email ORDER BY id ) as rnk
                FROM Person) 
        WHERE rnk>1);