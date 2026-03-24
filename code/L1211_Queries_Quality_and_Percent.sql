-- LeetCode 1211: Queries Quality and Percentage
-- Difficulty: Medium (LeetCode)
-- Pattern: GROUP BY + CASE
-- Concept: Ratio Calculation
-- Approach: Group by query_name, calculate average rating/position as quality, and use CASE to find percentage of ratings below 3

SELECT query_name,  
        ROUND(avg(rating/position),2) AS quality, 
        ROUND(
            ( (SUM(CASE WHEN rating<3 THEN 1 ELSE 0 END) /COUNT(*) ) *100 )
            ,2) AS poor_query_percentage
FROM Queries 
group by query_name;