---------------------------------------------------------
-- TASK 6: SALES TREND ANALYSIS USING AGGREGATIONS
-- FULL SQL SCRIPT (SQLite Compatible)
---------------------------------------------------------

---------------------------------------------------------
-- 1. MAIN MONTHLY REVENUE + TOTAL ORDERS QUERY
---------------------------------------------------------
SELECT
    strftime('%Y', "Order Date") AS Year,
    strftime('%m', "Order Date") AS Month,
    SUM("List Price" * Quantity) AS Monthly_Revenue,
    COUNT(DISTINCT "Order Id") AS Total_Orders
FROM mytable
GROUP BY Year, Month
ORDER BY Year, Month;


---------------------------------------------------------
-- 2. TOP 3 MONTHS BY REVENUE
---------------------------------------------------------
SELECT
    strftime('%Y-%m', "Order Date") AS YearMonth,
    SUM("List Price" * Quantity) AS Revenue
FROM mytable
GROUP BY YearMonth
ORDER BY Revenue DESC
LIMIT 3;


---------------------------------------------------------
-- 3. FILTER SALES FOR A SPECIFIC YEAR (EX: 2023)
---------------------------------------------------------
SELECT
    strftime('%Y-%m', "Order Date") AS YearMonth,
    SUM("List Price" * Quantity) AS Monthly_Revenue,
    COUNT(DISTINCT "Order Id") AS Total_Orders
FROM mytable
WHERE "Order Date" BETWEEN '2023-01-01' AND '2023-12-31'
GROUP BY YearMonth
ORDER BY YearMonth;


---------------------------------------------------------
-- 4. YEAR-WISE TOTAL REVENUE
---------------------------------------------------------
SELECT
    strftime('%Y', "Order Date") AS Year,
    SUM("List Price" * Quantity) AS Total_Revenue
FROM mytable
GROUP BY Year
ORDER BY Year;


---------------------------------------------------------
-- 5. CATEGORY-WISE MONTHLY REVENUE
---------------------------------------------------------
SELECT
    strftime('%Y-%m', "Order Date") AS YearMonth,
    Category,
    SUM("List Price" * Quantity) AS Revenue
FROM mytable
GROUP BY YearMonth, Category
ORDER BY YearMonth, Revenue DESC;


---------------------------------------------------------
-- 6. STATE-WISE TOTAL REVENUE
---------------------------------------------------------
SELECT
    State,
    SUM("List Price" * Quantity) AS Total_Revenue
FROM mytable
GROUP BY State
ORDER BY Total_Revenue DESC;


---------------------------------------------------------
-- 7. MOST SOLD PRODUCT (BY QUANTITY)
---------------------------------------------------------
SELECT
    "Product Id",
    SUM(Quantity) AS Total_Quantity
FROM mytable
GROUP BY "Product Id"
ORDER BY Total_Quantity DESC
LIMIT 1;


---------------------------------------------------------
-- 8. MOST PROFITABLE PRODUCT (REVENUE)
---------------------------------------------------------
SELECT
    "Product Id",
    SUM("List Price" * Quantity) AS Total_Revenue
FROM mytable
GROUP BY "Product Id"
ORDER BY Total_Revenue DESC
LIMIT 1;


---------------------------------------------------------
-- 9. SEGMENT-WISE REVENUE
---------------------------------------------------------
SELECT
    Segment,
    SUM("List Price" * Quantity) AS Revenue
FROM mytable
GROUP BY Segment
ORDER BY Revenue DESC;


---------------------------------------------------------
-- 10. CITY-WISE TOP 10 REVENUE
---------------------------------------------------------
SELECT
    City,
    SUM("List Price" * Quantity) AS Revenue
FROM mytable
GROUP BY City
ORDER BY Revenue DESC
LIMIT 10;


---------------------------------------------------------
-- 11. AVERAGE ORDER VALUE (AOV)
---------------------------------------------------------
SELECT
    AVG("List Price" * Quantity) AS Avg_Order_Value
FROM mytable;


---------------------------------------------------------
-- 12. DATASET SUMMARY
---------------------------------------------------------
SELECT
    COUNT(DISTINCT "Order Id") AS Total_Orders,
    SUM("List Price" * Quantity) AS Total_Revenue,
    AVG("List Price" * Quantity) AS Avg_Order_Value,
    MIN("Order Date") AS Start_Date,
    MAX("Order Date") AS End_Date
FROM mytable;
