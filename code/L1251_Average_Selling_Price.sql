-- LeetCode 1251: Average Selling Price
-- Difficulty: Easy (LeetCode)
-- Pattern: JOIN + Aggregation
-- Concept: Weighted Average
-- Approach: Compute weighted average using sum(price * units) divided by total units

SELECT p.product_id, 
    ROUND( 
            NVL(
                (sum(p.price*u.units)/ sum(u.units))
                ,0)
                ,2) as average_price
FROM Prices p
LEFT JOIN UnitsSold u
ON p.product_id=u.product_id
AND p.start_date<=u.purchase_date
AND p.end_date>=u.purchase_date
group by p.product_id;

/*
From Question
1.Average selling price = Total Price of Product / Number of products sold.
2.Average selling price for product 1 = ((100 * 5) + (15 * 20)) / 115 = 6.96
3.Average selling price for product 2 = ((200 * 15) + (30 * 30)) / 230 = 16.96
We cannot use directly avg(p.price*u.units) and group by product id because it will do avg based on productid and not on units total
So approach two is taking sum of price*units and sum of units -> explicit avg
Also, there could possibility of productid with no sales, then NVL for handling null
*/