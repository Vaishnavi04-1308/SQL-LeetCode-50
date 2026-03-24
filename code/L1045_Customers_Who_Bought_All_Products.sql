-- LeetCode 1045: Customers Who Bought All Products
-- Difficulty: Medium (LeetCode)
-- Pattern: GROUP BY + HAVING + Subquery
-- Concept: Set Comparison
-- Approach: Compare distinct product count per customer with total product count

SELECT customer_id
FROM Customer
GROUP BY customer_id
HAVING count(distinct(product_key)) = (SELECT COUNT(*) FROM Product );