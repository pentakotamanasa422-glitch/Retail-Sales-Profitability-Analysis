-- ------------------------------------------------------------
-- PROJECT  : Retail Sales & Profitability Analysis
-- DATABASE : Superstore_Analysis
-- SCRIPT   : JOIN Analysis
-- PURPOSE  : Analyze returned orders and regional performance.
-- ------------------------------------------------------------

USE Superstore_Analysis;
GO

-- ------------------------------------------------------------
-- 1. RETURNS TABLE STRUCTURE
-- What columns and data types are defined in Returns?
-- ------------------------------------------------------------

EXEC sp_help 'dbo.Returns';
GO

-- ------------------------------------------------------------
-- 2. PEOPLE TABLE STRUCTURE
-- What columns and data types are defined in People?
-- ------------------------------------------------------------

EXEC sp_help 'dbo.People';
GO

-- ------------------------------------------------------------
-- 3. RETURNS DATA VALIDATION
-- Check record counts, returned status, and duplicate order IDs.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS Total_Return_Records
FROM dbo.Returns;

SELECT
    Returned,
    COUNT(*) AS Order_Count
FROM dbo.Returns
GROUP BY Returned;

SELECT
    Order_ID,
    COUNT(*) AS Duplicate_Count
FROM dbo.Returns
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- ------------------------------------------------------------
-- 4. REGIONAL MANAGER DATA VALIDATION
-- Check manager records, region mapping, duplicates, and NULLs.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS Total_Manager_Records
FROM dbo.People;

SELECT
    [Regional Manager],
    Region
FROM dbo.People;

SELECT
    Region,
    COUNT(*) AS Manager_Count
FROM dbo.People
GROUP BY Region
HAVING COUNT(*) > 1;

SELECT
    *
FROM dbo.People
WHERE [Regional Manager] IS NULL
   OR Region IS NULL;

-- ------------------------------------------------------------
-- 5. INNER JOIN - RETURNED ORDERS
-- Retrieve order details for orders listed in Returns.
-- ------------------------------------------------------------

SELECT
    O.Order_ID,
    O.Order_Date,
    O.Customer_Name,
    O.Sales,
    O.Profit,
    R.Returned
FROM dbo.R_Orders AS O
INNER JOIN dbo.Returns AS R
    ON O.Order_ID = R.Order_ID;

-- ------------------------------------------------------------
-- 6. RETURNED ORDERS SUMMARY
-- Summarize product lines, unique orders, sales, and profit.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS Returned_Order_Lines,
    COUNT(DISTINCT O.Order_ID) AS Unique_Returned_Orders,
    SUM(O.Sales) AS Total_Returned_Sales,
    SUM(O.Profit) AS Total_Returned_Profit
FROM dbo.R_Orders AS O
INNER JOIN dbo.Returns AS R
    ON O.Order_ID = R.Order_ID;

-- ------------------------------------------------------------
-- 7. LEFT JOIN - NON-RETURNED ORDERS
-- Identify orders without a matching record in Returns.
-- ------------------------------------------------------------

SELECT
    O.Order_ID,
    O.Customer_Name,
    O.Category,
    O.Sales,
    R.Returned
FROM dbo.R_Orders AS O
LEFT JOIN dbo.Returns AS R
    ON O.Order_ID = R.Order_ID
WHERE R.Order_ID IS NULL;

-- ------------------------------------------------------------
-- 8. RETURN RATE
-- Calculate returned unique orders as a percentage of all orders.
-- ------------------------------------------------------------

SELECT
    COUNT(DISTINCT R.Order_ID) AS Total_Returned_Orders,
    (
        SELECT COUNT(DISTINCT Order_ID)
        FROM dbo.R_Orders
    ) AS Total_Orders,
    CAST(
        COUNT(DISTINCT R.Order_ID) * 100.0 /
        NULLIF(
            (
                SELECT COUNT(DISTINCT Order_ID)
                FROM dbo.R_Orders
            ),
            0
        )
        AS DECIMAL(10,2)
    ) AS Return_Rate_Percentage
FROM dbo.Returns AS R
INNER JOIN dbo.R_Orders AS O
    ON R.Order_ID = O.Order_ID;

-- ------------------------------------------------------------
-- 9. REGIONAL MANAGER ORDER DETAILS
-- Match each order to its regional manager.
-- ------------------------------------------------------------

SELECT
    P.[Regional Manager],
    P.Region,
    O.Order_ID,
    O.Sales,
    O.Profit
FROM dbo.R_Orders AS O
INNER JOIN dbo.People AS P
    ON O.Region = P.Region
ORDER BY
    P.Region,
    O.Order_ID;

-- ------------------------------------------------------------
-- 10. REGIONAL MANAGER ORDER SUMMARY
-- Count order lines and unique orders for each manager.
-- ------------------------------------------------------------

SELECT
    P.[Regional Manager],
    P.Region,
    COUNT(*) AS Total_Order_Lines,
    COUNT(DISTINCT O.Order_ID) AS Total_Unique_Orders
FROM dbo.R_Orders AS O
INNER JOIN dbo.People AS P
    ON O.Region = P.Region
GROUP BY
    P.[Regional Manager],
    P.Region
ORDER BY
    P.Region;

-- ------------------------------------------------------------
-- 11. REGIONAL PROFIT MARGIN ANALYSIS
-- Calculate profit margin for each regional manager.
-- ------------------------------------------------------------

SELECT
    P.[Regional Manager],
    P.Region,
    SUM(O.Sales) AS Total_Sales,
    SUM(O.Profit) AS Total_Profit,
    CAST(
        SUM(O.Profit) * 100.0 / NULLIF(SUM(O.Sales), 0)
        AS DECIMAL(10,2)
    ) AS Profit_Margin_Percentage
FROM dbo.R_Orders AS O
INNER JOIN dbo.People AS P
    ON O.Region = P.Region
GROUP BY
    P.[Regional Manager],
    P.Region
ORDER BY
    Profit_Margin_Percentage DESC;
GO
