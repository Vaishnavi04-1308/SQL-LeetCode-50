-- LeetCode 1661: Average Time of Process per Machine
-- Difficulty: Easy (LeetCode)
-- Pattern: Self Join + Aggregation
-- Concept: Time Difference Calculation
-- Approach: Join start and end records for each process and compute average processing time

WITH time_taken_tbl as
    (SELECT a.machine_id, b.process_id,(b.timestamp-a.timestamp) time_taken
    FROM Activity a
    INNER JOIN Activity b
    ON a.machine_id=b.machine_id
    AND a.process_id=b.process_id
    AND a.activity_type='start'
    AND b.activity_type='end')
SELECT machine_id, ROUND(avg(time_taken),3) as processing_time
FROM time_taken_tbl
GROUP BY machine_id
ORDER BY machine_id;



/* Solution without CTE */
SELECT 
    a.machine_id,
    ROUND(AVG(b.timestamp - a.timestamp), 3) AS processing_time
FROM Activity a
JOIN Activity b
  ON a.machine_id = b.machine_id
 AND a.process_id = b.process_id
 AND a.activity_type = 'start'
 AND b.activity_type = 'end'
GROUP BY a.machine_id
ORDER BY a.machine_id;
