-- LeetCode 1321: Restaurant Growth
-- Difficulty: Medium (LeetCode)
-- Pattern: Window Function (Running Sum + AVG)
-- Concept: Rolling Average
-- Approach: Aggregate daily revenue and compute 7-day rolling sum and average using window functions

WITH visited_tbl AS
    (SELECT TO_CHAR(visited_on,'YYYY-MM-DD') AS visited_on, sum(amount) as amount  
    FROM Customer
    GROUP BY TO_CHAR(visited_on,'YYYY-MM-DD')
    )
SELECT visited_on,amount,average_amount FROM
    (SELECT visited_on, 
        sum(amount) OVER (ORDER BY visited_on 
                        ROWS BETWEEN 6  PRECEDING AND CURRENT ROW) as amount, 
        ROUND(avg(amount) OVER (ORDER BY visited_on 
                        ROWS BETWEEN 6  PRECEDING AND CURRENT ROW),2) AS average_amount,
        ROW_NUMBER() OVER (ORDER BY visited_on) AS rnk
    FROM visited_tbl
    )
WHERE rnk>6;