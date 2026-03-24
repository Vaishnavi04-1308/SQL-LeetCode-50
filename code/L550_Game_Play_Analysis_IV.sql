-- LeetCode 550: Game Play Analysis IV
-- Difficulty: Medium (LeetCode)
-- Pattern: Window Function (LEAD) + Aggregation
-- Concept: Retention Analysis
-- Approach: Identify each player’s first login using ROW_NUMBER and get next login using LEAD.
--           Use CASE to flag next-day logins and calculate fraction using conditional aggregation.

WITH lead_tbl AS
        (SELECT player_id, event_date, 
        LEAD(event_date) OVER(PARTITION BY player_id ORDER BY event_date) as next_date,
        ROW_NUMBER() OVER(PARTITION BY player_id ORDER BY event_date) AS rnk
        FROM Activity)
SELECT round(
            (COUNT(DISTINCT(CASE WHEN next_date=event_date+1 THEN player_id END)) 
                    /count(DISTINCT (player_id))*1.0)
            ,2) as fraction
FROM lead_tbl
WHERE rnk=1;