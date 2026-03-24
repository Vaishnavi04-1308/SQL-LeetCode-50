-- LeetCode 1148: Article Views I
-- Difficulty: Easy (LeetCode)
-- Pattern: Filtering + DISTINCT
-- Concept: Self-condition Filtering
-- Approach: Select distinct users where author_id equals viewer_id

SELECT DISTINCT author_id as id
FROM Views
WHERE author_id=viewer_id
ORDER BY author_id;