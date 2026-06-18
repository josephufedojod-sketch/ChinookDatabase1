--Title:

--Chinook Music Store Database Analysis — Customer, Revenue & Sales Insights

-- View all tables in the database
SELECT TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLES;

--Insight:

-- This helps identify all available tables and understand the database structure before analysis.

-- Get customers from USA
SELECT *
FROM Customer
WHERE Country = 'USA'
ORDER BY LastName, FirstName;

Insight:

-- Filtering shows customer distribution by country. USA customers form a key segment for analysis.

-- Total spending per customer
SELECT CustomerId,SUM(Total) AS TotalSpent
FROM Invoice
GROUP BY CustomerId
ORDER BY TotalSpent DESC;

--Insight:

-- A small group of customers contribute the highest revenue, showing a strong Pareto (80/20) effect.

-- Revenue by country
SELECT BillingCountry,
	 SUM(Total) AS Revenue
FROM Invoice
GROUP BY BillingCountry
ORDER BY Revenue DESC;

--Insight:

-- Revenue is concentrated in a few countries, with USA leading, indicating strong regional performance differences.

-- Monthly revenue trend
SELECT
YEAR(InvoiceDate) AS Year,
MONTH(InvoiceDate) AS Month,
SUM(Total) AS MonthlyRevenue
FROM Invoice
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate)
ORDER BY Year, Month;

--Insight:

-- Revenue fluctuates over time, showing seasonal patterns in customer purchasing behavior.

-- Customer purchase details
SELECT 
c.FirstName,
c.LastName,
i.InvoiceId,
i.Total
FROM Customer c
INNER JOIN Invoice i 
ON c.CustomerId = i.CustomerId

--Insight:

-- Joining tables reveals how individual customers contribute to total invoice revenue.

-- Top 5 customers by revenue
SELECT TOP 5
CustomerId,
SUM(Total) AS TotalSpent
FROM Invoice
GROUP BY CustomerId
ORDER BY TotalSpent DESC;

--Insight:

-- Top 5 customers generate a large portion of total revenue, making them high-value customers for retention strategies.

-- High performing countries (above threshold)
SELECT BillingCountry,
	 SUM(Total) AS Revenue
FROM Invoice
GROUP BY BillingCountry
HAVING SUM(Total) > 40
ORDER BY Revenue DESC;

--Insight:

-- Only a few countries exceed the revenue threshold, showing uneven geographic performance.

--Overall Insights (Chinook Database)

--The analysis of the Chinook music store database reveals clear patterns in customer purchasing behavior, revenue distribution, and regional performance.

-- 1. Revenue is highly concentrated among a small group of customers

--A few high-value customers contribute a large portion of total revenue. This follows the Pareto principle (80/20 rule), where most sales come from a small percentage of customers.

--2. Geographic performance is uneven

--Revenue is dominated by a few countries, especially the USA, while other regions contribute significantly less. This shows that sales are not evenly distributed globally and suggests strong regional market dependence.

--3. Customer purchasing behavior varies widely

--Some customers make frequent or high-value purchases, while many others contribute minimally. This indicates a mixed customer base with both loyal and occasional buyers.

--4. Sales show fluctuations over time

--Revenue is not constant across months, suggesting time-based variation or seasonal purchasing patterns. This can help in planning marketing or promotions.

--5. Data relationships enable strong business insights

--The relational structure (Customer → Invoice → InvoiceLine → Track) allows deep analysis of customer behavior, sales trends, and product performance.

--Final Summary

--Overall, Chinook demonstrates a typical retail music business pattern: few customers and regions drive most revenue, while sales behavior is uneven but structured enough for targeted marketing and customer segmentation strategies.