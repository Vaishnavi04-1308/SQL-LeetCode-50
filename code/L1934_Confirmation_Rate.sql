-- LeetCode 1934: Confirmation Rate
-- Difficulty: Medium (LeetCode)
-- Pattern: LEFT JOIN + CASE + Aggregation
-- Concept: Ratio Calculation
-- Approach: Aggregate confirmation actions per user and divide confirmed count by total requests

WITH Requests_tbl AS
    (SELECT User_id, 
            count(*) as total_requests,
            SUM(CASE WHEN action='confirmed' THEN 1 ELSE 0 END) as confirmed_requests
    FROM Confirmations
    GROUP BY User_id)
SELECT s.user_id, 
       ROUND(NVL(
        (r.confirmed_requests/ NULLIF(r.total_requests,0)),0)
        ,2) as confirmation_rate
FROM Signups s
LEFT JOIN Requests_tbl r
ON s.user_id=r.user_id;