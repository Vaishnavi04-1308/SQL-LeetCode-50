-- LeetCode 585: Investments in 2016
-- Difficulty: Medium (LeetCode)
-- Pattern: Window Function + Aggregation
-- Concept: Conditional Aggregation
-- Approach: Use window counts to identify duplicate tiv_2015 and unique (lat, lon).
--           Filter valid records and sum tiv_2016.

SELECT ROUND(sum(tiv_2016),2) AS tiv_2016 FROM
            (SELECT tiv_2016,
                COUNT(*) OVER (PARTITION BY tiv_2015) AS tiv_2015_count,
                COUNT(*) OVER (PARTITION BY lat, lon) AS loc_count
            FROM Insurance
            )
WHERE tiv_2015_count >1
AND loc_count=1;