-- ------------------------------------------------------------
-- PROJECT  : Retail Sales & Profitability Analysis
-- DATABASE : Superstore_Analysis
-- SCRIPT   : Business Analysis
-- PURPOSE  : Analyze sales and profitability across key business dimensions.
-- ------------------------------------------------------------

USE Superstore_Analysis;
GO

-- ------------------------------------------------------------
-- 1. OVERALL BUSINESS KPIs
-- What are the overall sales, profit, order, and customer totals?
-- ------------------------------------------------------------
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT [Order_ID]) AS Total_Orders,
    COUNT(DISTINCT [Customer_ID]) AS Unique_Customers
FROM dbo.R_Orders;

-- ------------------------------------------------------------
-- 2. CATEGORY-WISE SALES AND PROFIT
-- How do product categories compare by sales and profit?
-- ------------------------------------------------------------
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY Category
ORDER BY Total_Sales DESC;

-- ------------------------------------------------------------
-- 3. SUB-CATEGORY-WISE SALES AND PROFIT
-- How do product sub-categories compare by sales and profit?
-- ------------------------------------------------------------
SELECT
    Sub_Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;

-- ------------------------------------------------------------
-- 4. REGION-WISE SALES AND PROFIT
-- How does sales and profit performance vary by region?
-- ------------------------------------------------------------
SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY Region
ORDER BY Total_Sales DESC;

-- ------------------------------------------------------------
-- 5. STATE-WISE SALES AND PROFIT
-- Which states contribute the most sales and profit?
-- ------------------------------------------------------------
SELECT
    State_Province,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY State_Province
ORDER BY Total_Sales DESC;

-- ------------------------------------------------------------
-- 6. SEGMENT-WISE PERFORMANCE
-- How do customer segments compare across key business metrics?
-- ------------------------------------------------------------
SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT [Order_ID]) AS Total_Orders,
    COUNT(DISTINCT [Customer_ID]) AS Total_Customers,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0),
        2
    ) AS Profit_Margin_Pct
FROM dbo.R_Orders
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- ------------------------------------------------------------
-- END OF BUSINESS ANALYSIS
-- ------------------------------------------------------------
