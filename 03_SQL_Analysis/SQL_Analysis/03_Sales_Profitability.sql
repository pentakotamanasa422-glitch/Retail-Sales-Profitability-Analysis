-- ------------------------------------------------------------
-- PROJECT : Retail Sales & Profitability Analysis
-- SCRIPT  : Sales and Profitability Analysis
-- TABLE   : dbo.R_Orders
-- PURPOSE : Analyse sales, profit, products, customers, and discounts.
-- ------------------------------------------------------------

-- ------------------------------------------------------------
-- 1. Monthly Sales and Profit Trend
-- How do sales and profit change by month?
-- ------------------------------------------------------------

SELECT
    YEAR([Order_Date]) AS Order_Year,
    MONTH([Order_Date]) AS Month_Number,
    DATENAME(MONTH, [Order_Date]) AS Month_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY
    YEAR([Order_Date]),
    MONTH([Order_Date]),
    DATENAME(MONTH, [Order_Date])
ORDER BY
    Order_Year,
    Month_Number;

-- ------------------------------------------------------------
-- 2. Yearly Sales and Profit Trend
-- How do sales and profit compare across years?
-- ------------------------------------------------------------

SELECT
    YEAR([Order_Date]) AS Order_Year,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY
    YEAR([Order_Date])
ORDER BY
    Order_Year;

-- ------------------------------------------------------------
-- 3. Top 10 Products by Sales and Profit
-- Which products lead in sales and total profit?
-- ------------------------------------------------------------

-- 3.1 Top 10 Products by Sales

SELECT TOP 10
    [Product_Name],
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY
    [Product_Name]
ORDER BY
    Total_Sales DESC;

-- 3.2 Top 10 Products by Profit

SELECT TOP 10
    [Product_Name],
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY
    [Product_Name]
ORDER BY
    Total_Profit DESC;

-- ------------------------------------------------------------
-- 4. Loss-Making Products
-- Which products have negative total profit?
-- ------------------------------------------------------------

SELECT
    [Product_Name],
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY
    [Product_Name]
HAVING
    SUM(Profit) < 0
ORDER BY
    Total_Profit ASC;

-- ------------------------------------------------------------
-- 5. Loss-Making Sub-Categories
-- Which sub-categories have negative total profit?
-- ------------------------------------------------------------

SELECT
    [Sub_Category],
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY
    [Sub_Category]
HAVING
    SUM(Profit) < 0
ORDER BY
    Total_Profit ASC;

-- ------------------------------------------------------------
-- 6. Top 10 Customers
-- Which customers generate the highest total sales?
-- ------------------------------------------------------------

SELECT TOP 10
    [Customer_ID],
    [Customer_Name],
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY
    [Customer_ID],
    [Customer_Name]
ORDER BY
    Total_Sales DESC;

-- ------------------------------------------------------------
-- 7. Discount Band Analysis
-- How do discount levels relate to sales and profit?
-- ------------------------------------------------------------

SELECT
    CASE
        WHEN TRY_CAST(REPLACE(Discount, '%', '') AS FLOAT) IS NULL
            THEN 'Invalid Discount'
        WHEN TRY_CAST(REPLACE(Discount, '%', '') AS FLOAT) = 0
            THEN 'No Discount'
        WHEN TRY_CAST(REPLACE(Discount, '%', '') AS FLOAT) <= 20
            THEN 'Low Discount'
        WHEN TRY_CAST(REPLACE(Discount, '%', '') AS FLOAT) <= 40
            THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS Discount_Band,

    COUNT(*) AS Total_Order_Lines,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,

    AVG(
        TRY_CAST(REPLACE(Discount, '%', '') AS FLOAT) / 100.0
    ) AS Average_Discount

FROM dbo.R_Orders

GROUP BY
    CASE
        WHEN TRY_CAST(REPLACE(Discount, '%', '') AS FLOAT) IS NULL
            THEN 'Invalid Discount'
        WHEN TRY_CAST(REPLACE(Discount, '%', '') AS FLOAT) = 0
            THEN 'No Discount'
        WHEN TRY_CAST(REPLACE(Discount, '%', '') AS FLOAT) <= 20
            THEN 'Low Discount'
        WHEN TRY_CAST(REPLACE(Discount, '%', '') AS FLOAT) <= 40
            THEN 'Medium Discount'
        ELSE 'High Discount'
    END

ORDER BY
    Average_Discount;

/*
================================================================================
END OF DAY 5 - SALES & PROFITABILITY ANALYSIS
================================================================================
*/
