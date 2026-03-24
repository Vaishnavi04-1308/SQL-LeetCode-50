-- LeetCode 1581: Customer Who Visited but Did Not Make Any Transactions
-- Difficulty: Easy (LeetCode)
-- Pattern: LEFT JOIN + NULL Filtering
-- Concept: Missing Data Detection
-- Approach: LEFT JOIN visits with transactions and filter rows where transaction is NULL

SELECT v.customer_id, count(customer_id) as count_no_trans
FROM Visits v
LEFT JOIN Transactions t
ON v.visit_id=t.visit_id
WHERE t.visit_id is null
GROUP BY customer_id;

