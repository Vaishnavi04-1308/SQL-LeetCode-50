-- LeetCode 602: Friend Requests II - Who Has the Most Friends
-- Difficulty: Medium (LeetCode)
-- Pattern: UNION ALL + GROUP BY + Window Function
-- Concept: Aggregation + Ranking
-- Approach: Combine requester and accepter ids, count occurrences, and select highest using ranking

WITH count_tbl AS
    (SELECT id,
            COUNT(id) as num,
            DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) as rnk
    FROM
        (SELECT requester_id as id
        FROM RequestAccepted
        UNION ALL
        SELECT accepter_id as id
        FROM RequestAccepted) 
    GROUP BY id)
SELECT id, num 
FROM count_tbl
WHERE rnk=1;