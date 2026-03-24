-- LeetCode 1164: Product Price at a Given Date
-- Difficulty: Medium (LeetCode)
-- Pattern: Window Function (ROW_NUMBER) + UNION
-- Concept: Latest Record per Group
-- Approach: Get latest price per product before given date using ROW_NUMBER and handle missing with default value

SELECT product_id, new_price  as price FROM
    (SELECT product_id, new_price, change_date, 
        ROW_NUMBER() OVER 
        (PARTITION BY product_id ORDER BY change_date DESC) as rnk 
    FROM Products
    WHERE change_date<='2019-08-16')
WHERE rnk=1
UNION ALL
SELECT product_id, 10 as price
FROM Products
GROUP BY product_id
HAVING MIN(change_date)>'2019-08-16';