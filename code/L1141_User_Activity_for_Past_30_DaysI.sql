-- LeetCode 1141: User Activity for the Past 30 Days I
-- Difficulty: Easy (LeetCode)
-- Pattern: Filtering + GROUP BY
-- Concept: Time-based Aggregation
-- Approach: Filter records within date range and count distinct users per day

SELECT to_char(activity_date,'YYYY-MM-DD') as day, COUNT(DISTINCT user_id) as active_users
FROM Activity
WHERE activity_date >'2019-06-27' and activity_date< '2019-07-28'
group by to_char(activity_date,'YYYY-MM-DD')
ORDER BY to_char(activity_date,'YYYY-MM-DD') ;