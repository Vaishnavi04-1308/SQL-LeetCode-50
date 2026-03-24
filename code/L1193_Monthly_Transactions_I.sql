-- LeetCode 1193: Monthly Transactions I
-- Difficulty: Medium (LeetCode)
-- Pattern: GROUP BY + CASE
-- Concept: Conditional Aggregation
-- Approach: Group by month and country and use CASE to calculate approved counts and amounts

SELECT to_char(trans_date,'YYYY-MM') as month, 
        country,
        count(*) as trans_count, 
        sum(CASE WHEN state='approved' THEN 1 ELSE 0 END) as approved_count,
        sum(amount) as trans_total_amount,
        sum(CASE WHEN state='approved' THEN amount ELSE 0 END) as approved_total_amount
FROM Transactions
group by to_char(trans_date,'YYYY-MM'),country;