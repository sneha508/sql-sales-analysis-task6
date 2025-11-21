📊 Sales Trend Analysis 

This project performs sales trend analysis using SQL on SQLiteOnline.com.
Monthly revenue, order count, and top sales months are calculated using SQL aggregation.

🛠 Tools
SQLiteOnline.com
SQL (SUM, COUNT, GROUP BY, ORDER BY)
strftime() for date extraction

📁 Dataset
Imported into SQLiteOnline using:
orders.sql (recommended)
or
CSV upload option
Table Name → mytable

📜 Main SQL Queries
Monthly Revenue + Orders
SELECT
  strftime('%Y', "Order Date") AS Year,
  strftime('%m', "Order Date") AS Month,
  SUM("List Price" * Quantity) AS Monthly_Revenue,
  COUNT(DISTINCT "Order Id") AS Total_Orders
FROM mytable
GROUP BY Year, Month
ORDER BY Year, Month;

Top 3 Revenue Months
SELECT
  strftime('%Y-%m', "Order Date") AS YearMonth,
  SUM("List Price" * Quantity) AS Revenue
FROM mytable
GROUP BY YearMonth
ORDER BY Revenue DESC
LIMIT 3;

📸 Output
Screenshots of the query results from SQLiteOnline are included in the /screenshots folder.
✅ Outcome

✔ Monthly sales trend identified
✔ Top-performing months found
✔ SQL aggregation concepts learned
✔ Internship task completed

Created By:
Sneha Ravindra Kanade.
