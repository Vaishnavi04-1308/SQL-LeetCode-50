-- LeetCode 1070: Product Sales Analysis III
-- Difficulty: Medium (LeetCode)
-- Pattern: Window Function (DENSE_RANK)
-- Concept: First Occurrence per Group
-- Approach: Rank records per product by year and select first occurrence

WITH rnk_tbl AS
(SELECT s.*, 
    DENSE_RANK() OVER (
            PARTITION BY product_id ORDER BY year ) as rnk
FROM Sales s)
SELECT product_id, year as first_year, quantity, price
FROM rnk_tbl
WHERE rnk=1;