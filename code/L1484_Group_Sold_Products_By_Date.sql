-- LeetCode 1484: Group Sold Products By Date
-- Difficulty: Easy (LeetCode)
-- Pattern: GROUP BY + LISTAGG
-- Concept: String Aggregation
-- Approach: Group by date, count distinct products, and concatenate product names using LISTAGG

SELECT TO_CHAR(sell_date,'YYYY-MM-DD') as sell_date, 
    COUNT(*) as num_sold,
    LISTAGG(product,',')WITHIN GROUP(ORDER BY product) AS products
    FROM ( SELECT DISTINCT sell_date, product FROM Activities)
GROUP BY TO_CHAR(sell_date,'YYYY-MM-DD')
ORDER BY sell_date;