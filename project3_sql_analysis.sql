--===================================================================================
--PROJECT 3 : SQL Data Analysis - DecodeLabs Order===================================
--DecodeLabs Industrial Training Kit - Batch 2026
--Dataset: Orders (1,200 rows) - e-commerce order history
--Author:Israel Umoren
--Date: July 2026
--===================================================================================
--Goal: Use SQL queries to extract insights from the dataset.
--Skills demonstrated: SELECT, WHERE, ORDER BY, GROUP BY,
--HAVING, aggregate functions (COUNT, SUM, AVG), window functions
--===================================================================================

--===================================================================================
--Step 0: Data Type cleanup
--UnitPrice and TotalPrice contained '$' and ',' symbols
--from the CSV import; cleaned before converting to DECIMAL for analysis
--===================================================================================
UPDATE orders
SET UnitPrice = REPLACE(UnitPrice, '$', '')
WHERE UnitPrice LIKE '$%';

UPDATE orders
SET TotalPrice = REPLACE(REPLACE(REPLACE(TotalPrice, '"', ''), '$', ''), ',', '')
WHERE TotalPrice LIKE '%$%' OR TotalPrice LIKE '%"%';

ALTER TABLE orders ALTER COLUMN Quantity INT;
ALTER TABLE orders ALTER COLUMN UnitPrice DECIMAL(10,2);
ALTER TABLE orders ALTER COLUMN TotalPrice DECIMAL(10,2);
ALTER TABLE orders ALTER COLUMN ItemsInCart INT;
ALTER TABLE orders ALTER COLUMN YEAR INT;
ALTER TABLE orders ALTER COLUMN Date DATE;

--========================================================================================
--Step 1: BASIC SELECT + WHERE
--========================================================================================
-- Q1: Show all orders that were cancelled
SELECT OrderID, Product, TotalPrice, OrderStatus
FROM orders
WHERE OrderStatus = 'Cancelled';

-- Q2: Show all high-value orders over $500
SELECT OrderID, Product, TotalPrice
FROM orders
WHERE TotalPrice > 500;

-- Q3: Find all orders paid for using a coupon code
SELECT OrderID, Product, CouponCode, TotalPrice
FROM orders
WHERE CouponCode IS NOT NULL AND CouponCode <> '';
--=================================================================================
--SECTION 2: SORTING WITH ORDER BY
--=================================================================================
-- Q4: List the 10 highest-value orders
SELECT TOP 10 OrderID, Product, TotalPrice, OrderStatus
FROM orders
ORDER BY TotalPrice DESC;

-- Q5: List orders from oldest to newest
SELECT OrderID, Date, Product, TotalPrice
FROM orders
ORDER BY Date ASC;
--====================================================================================
--SECTION 3: GROUP BY + AGGREGATIONS
--====================================================================================
--Q6: Which Product Generates The Most Total Revenue?
SELECT Product,
	COUNT(*) AS TotalOrders,
	SUM(TotalPrice) AS Revenue,
	AVG(UnitPrice) AS AvgUnitPrice
	FROM orders
	GROUP BY Product
	ORDER BY Revenue DESC;
-- Q7: Average order value by payment method
SELECT PaymentMethod,
       COUNT(*)            AS OrderCount,
       AVG(TotalPrice)      AS AvgOrderValue
FROM orders
GROUP BY PaymentMethod
ORDER BY AvgOrderValue DESC;

-- Q7: Average order value by payment method
SELECT PaymentMethod,
       COUNT(*)            AS OrderCount,
       AVG(TotalPrice)      AS AvgOrderValue
FROM orders
GROUP BY PaymentMethod
ORDER BY AvgOrderValue DESC;

-- Q8: Order status breakdown (Delivered / Cancelled / Returned / Shipped)
SELECT OrderStatus, COUNT(*) AS OrderCount
FROM orders
GROUP BY OrderStatus
ORDER BY OrderCount DESC;

-- Q9: Monthly sales trend
SELECT YEAR, MONTH, SUM(TotalPrice) AS MonthlyRevenue
FROM orders
GROUP BY YEAR, MONTH
ORDER BY YEAR, MONTH;

-- Q10: Which referral source brings in the most orders?
SELECT ReferralSource, COUNT(*) AS Orders
FROM orders
GROUP BY ReferralSource
ORDER BY Orders DESC;
--========================================================================================
--SECTION 4: HAVING (Filtering Aggregated Results)
--========================================================================================
-- Q11: Referral sources that brought in more than 50 orders
SELECT ReferralSource, COUNT(*) AS Orders
FROM orders
GROUP BY ReferralSource
HAVING COUNT(*) > 50
ORDER BY Orders DESC;

-- Q12: Products with average order value above $300
SELECT Product, AVG(TotalPrice) AS AvgOrderValue
FROM orders
GROUP BY Product
HAVING AVG(TotalPrice) > 300
ORDER BY AvgOrderValue DESC;
--==============================================================================================
-- SECTION 5: BONUS — PERCENTAGE CONTRIBUTION (WINDOW FUNCTION)
--==============================================================================================
-- Q13: What % of total revenue does each product contribute?
SELECT Product,
       SUM(TotalPrice) AS Revenue,
       CAST(SUM(TotalPrice) * 100.0 / SUM(SUM(TotalPrice)) OVER () AS DECIMAL(5,2)) AS PctOfTotalRevenue
FROM orders
GROUP BY Product
ORDER BY Revenue DESC;

-- Q14: Cancellation rate as a percentage of all orders
SELECT
    OrderStatus,
    COUNT(*) AS OrderCount,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER () AS DECIMAL(5,2)) AS PctOfAllOrders
FROM orders
GROUP BY OrderStatus
ORDER BY OrderCount DESC;