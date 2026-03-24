-- LeetCode 1174: Immediate Food Delivery II
-- Difficulty: Medium (LeetCode)
-- Pattern: Window Function + CASE + Aggregation
-- Concept: Conditional Percentage
-- Approach: Identify the first order for each customer and calculate the percentage where order date = preferred delivery date

WITH rnk_tbl as
(SELECT d.*,
        ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date) as rnk
FROM Delivery d)
SELECT 
    ROUND((
        (
        SUM(CASE WHEN order_date=customer_pref_delivery_date THEN 1 ELSE 0 END) / COUNT(*) 
        ) *100.0 ),2) as immediate_percentage
FROM rnk_tbl 
WHERE rnk=1;