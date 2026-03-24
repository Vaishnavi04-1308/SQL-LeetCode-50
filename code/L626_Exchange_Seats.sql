-- LeetCode 626: Exchange Seats
-- Difficulty: Medium (LeetCode)
-- Pattern: CASE WHEN + MOD
-- Concept: Row Transformation
-- Approach: Swap adjacent ids using odd-even logic and handle last row condition

SELECT (CASE WHEN MOD(id,2)=1 AND id = (SELECT MAX(id) from Seat) THEN id
            WHEN MOD(id,2)=1 THEN id+1
            ELSE  id-1 
            END) as id, student
FROM  Seat
ORDER BY id;