-- LeetCode 1204: Last Person to Fit in the Bus
-- Difficulty: Medium (LeetCode)
-- Pattern: Window Function (Running Sum)
-- Concept: Cumulative Sum
-- Approach: Calculate cumulative weight ordered by turn and find the last row where total weight <= 1000

SELECT person_name FROM Queue WHERE turn =
    (SELECT MAX(turn) FROM
        (SELECT turn,
            SUM(weight) OVER( 
                ORDER BY turn ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as curr_bus_weight
            FROM Queue)
    where curr_bus_weight<=1000
    )