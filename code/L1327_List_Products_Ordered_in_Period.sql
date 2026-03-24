-- LeetCode 1327: List Products Ordered in a Period
-- Difficulty: Easy (LeetCode)
-- Pattern: JOIN + GROUP BY + HAVING
-- Concept: Aggregation Filtering
-- Approach: Filter orders within date range, group by product, and keep products with total units >= 100

SELECT p.product_name, 
        sum(o.unit) AS unit
FROM Orders o
INNER JOIN Products p
ON o.product_id=p.product_id
WHERE o.order_date >= DATE'2020-02-01' 
AND o.order_date < DATE'2020-03-01' 
GROUP BY p.product_id, p.product_name
HAVING sum(o.unit)>=100;