-- LeetCode 1633: Percentage of Users Attended a Contest
-- Difficulty: Easy (LeetCode)
-- Pattern: GROUP BY + CROSS JOIN
-- Concept: Percentage Calculation
-- Approach: Count users per contest and divide by total users using CROSS JOIN

SELECT r.contest_id, 
    ROUND(COUNT(r.user_id) *100 /(u.total),2)  as percentage 
FROM Register r
CROSS JOIN (SELECT COUNT(*) AS total FROM Users) u
GROUP BY r.contest_id, u.total
ORDER BY percentage DESC, r.contest_id asc;



-- The below query also will work but the select query is run again and again
-- Hence cross join is better here as its a scalar value
SELECT contest_id,
       ROUND(COUNT(user_id) * 100 / (SELECT COUNT(*) FROM Users), 2) AS percentage
FROM Register
GROUP BY contest_id
ORDER BY percentage DESC, contest_id ASC;
