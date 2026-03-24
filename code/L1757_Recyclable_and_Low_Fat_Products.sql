-- LeetCode 1757: Recyclable and Low Fat Products
-- Difficulty: Easy (LeetCode)
-- Pattern: Filtering
-- Concept: Conditional Filtering
-- Approach: Filter products where both low_fats and recyclable are equal to 'Y'

SELECT product_id
FROM Products
WHERE low_fats = 'Y'
AND recyclable = 'Y';