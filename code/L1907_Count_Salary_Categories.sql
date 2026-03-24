-- LeetCode 1907: Count Salary Categories
-- Difficulty: Medium (LeetCode)
-- Pattern: CASE WHEN + Aggregation
-- Concept: Categorization
-- Approach: Classify accounts into salary categories using CASE and count records in each category

/* For Larger tables, this approach is better as union all will scan the table 3 times */
WITH acc_count_tbl AS
(SELECT category, COUNT(account_id) as accounts_count
FROM
    (SELECT account_id, 
        (CASE 
            WHEN income<20000 THEN 'Low Salary'
            WHEN income>50000 THEN 'High Salary'
            ELSE 'Average Salary'
        END) as category
    FROM Accounts)
GROUP BY  category)
SELECT d.category, NVL(a.accounts_count,0) as accounts_count FROM 
    (SELECT 'Low Salary' as category FROM DUAL
    UNION ALL
    SELECT 'Average Salary' as category FROM DUAL
    UNION ALL
    SELECT 'High Salary' as category FROM DUAL
    )d LEFT JOIN acc_count_tbl a
ON d.category=a.category; 


/* Union All Solution */
SELECT 'Low Salary' AS category, COUNT(*) AS accounts_count
FROM Accounts
WHERE income < 20000

UNION ALL

SELECT 'Average Salary' AS category, COUNT(*) AS accounts_count
FROM Accounts
WHERE income BETWEEN 20000 AND 50000

UNION ALL

SELECT 'High Salary' AS category, COUNT(*) AS accounts_count
FROM Accounts
WHERE income > 50000;