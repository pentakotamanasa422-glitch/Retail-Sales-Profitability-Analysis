-- ------------------------------------------------------------
-- PROJECT   : Retail Sales & Profitability Analysis
-- DATABASE  : Superstore_Analysis
-- TABLE     : R_Orders
-- SCRIPT    : Database Setup and Data Validation
-- PURPOSE  : Validate table structure, data completeness,
--             consistency, and numerical data quality.
-- ------------------------------------------------------------
USE Superstore_Analysis;
GO

-- ------------------------------------------------------------
-- 1. Confirm the active database.
-- ------------------------------------------------------------
SELECT
    DB_NAME() AS Current_Database;

-- ------------------------------------------------------------
-- 2. Count records in the orders table.
-- ------------------------------------------------------------
SELECT
    COUNT(*) AS Total_Records
FROM R_Orders;

-- ------------------------------------------------------------
-- 3. Confirm the number of columns.
-- ------------------------------------------------------------
SELECT
    COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'R_Orders';

-- ------------------------------------------------------------
-- 4. Inspect a sample of order records.
-- ------------------------------------------------------------
SELECT TOP 10 *
FROM R_Orders;

-- ------------------------------------------------------------
-- 5. Check whether Row_ID values are duplicated.
-- ------------------------------------------------------------
SELECT
    [Row_ID],
    COUNT(*) AS Duplicate_Count
FROM R_Orders
GROUP BY [Row_ID]
HAVING COUNT(*) > 1;

-- ------------------------------------------------------------
-- 6. Check key fields for missing values.
-- ------------------------------------------------------------
SELECT
    SUM(CASE WHEN Order_ID IS NULL THEN 1 ELSE 0 END) AS Null_Order_ID,
    SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END) AS Null_Order_Date,
    SUM(CASE WHEN Ship_Date IS NULL THEN 1 ELSE 0 END) AS Null_Ship_Date,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Null_Sales,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Null_Profit
FROM R_Orders;

-- ------------------------------------------------------------
-- 7. Review order and shipping date ranges.
-- ------------------------------------------------------------
SELECT
    MIN(Order_Date) AS First_Order_Date,
    MAX(Order_Date) AS Last_Order_Date,
    MIN(Ship_Date) AS First_Ship_Date,
    MAX(Ship_Date) AS Last_Ship_Date
FROM R_Orders;

-- ------------------------------------------------------------
-- 8. Find records where shipping precedes ordering.
-- ------------------------------------------------------------
SELECT *
FROM R_Orders
WHERE Ship_Date < Order_Date;

-- ------------------------------------------------------------
-- 9. Count records with negative profit.
-- ------------------------------------------------------------
SELECT
    COUNT(*) AS Negative_Profit_Count
FROM R_Orders
WHERE Profit < 0;

-- ------------------------------------------------------------
-- 10. Count records with zero profit.
-- ------------------------------------------------------------
SELECT
    COUNT(*) AS Zero_Profit_Count
FROM R_Orders
WHERE Profit = 0;

-- ------------------------------------------------------------
-- 11. Calculate total profit.
-- ------------------------------------------------------------
SELECT
    SUM(Profit) AS Total_Profit
FROM R_Orders;

-- ------------------------------------------------------------
-- 12. Classify records by profit status.
-- ------------------------------------------------------------
SELECT
    CASE
        WHEN Profit < 0 THEN 'Loss'
        WHEN Profit = 0 THEN 'No Profit No Loss'
        ELSE 'Profit'
    END AS Profit_Status,
    COUNT(*) AS Record_Count
FROM R_Orders
GROUP BY
    CASE
        WHEN Profit < 0 THEN 'Loss'
        WHEN Profit = 0 THEN 'No Profit No Loss'
        ELSE 'Profit'
    END;

-- ------------------------------------------------------------
-- 13. Check discount data type, values, and quality.
-- ------------------------------------------------------------
-- 13.1. Verify Discount column datatype
SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'R_Orders'
    AND COLUMN_NAME = 'Discount';

-- 13.2. Identify distinct Discount values
SELECT DISTINCT
    Discount
FROM R_Orders
ORDER BY Discount;

-- 13.3. Identify invalid Discount values
SELECT
    Discount,
    COUNT(*) AS Record_Count
FROM R_Orders
WHERE TRY_CAST(
        REPLACE(LTRIM(RTRIM(Discount)), '%', '')
        AS DECIMAL(10,4)
    ) IS NULL
    AND Discount IS NOT NULL
    AND LTRIM(RTRIM(Discount)) <> ''
GROUP BY Discount
ORDER BY Discount;

-- 13.4. Validate NULL and blank Discount values
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Discount IS NULL THEN 1
        ELSE 0
    END) AS Null_Count,
    SUM(CASE
        WHEN LTRIM(RTRIM(Discount)) = '' THEN 1
        ELSE 0
    END) AS Blank_Count
FROM R_Orders;

-- 13.5. Calculate average Discount
SELECT
    AVG(TRY_CAST(
        REPLACE(LTRIM(RTRIM(Discount)), '%', '')
        AS DECIMAL(10,4)
    )) AS Average_Discount
FROM R_Orders;

-- ------------------------------------------------------------
-- 14. Review quantity data type, values, and quality.
-- ------------------------------------------------------------
-- 14.1. Verify Quantity column datatype
SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'R_Orders'
    AND COLUMN_NAME = 'Quantity';

-- 14.2. Identify distinct Quantity values
SELECT DISTINCT
    Quantity
FROM R_Orders
ORDER BY Quantity;

-- 14.3. Analyze Quantity value distribution
SELECT
    Quantity,
    COUNT(*) AS Record_Count
FROM R_Orders
GROUP BY Quantity
ORDER BY Quantity;

-- 14.4. Validate NULL Quantity values
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Quantity IS NULL THEN 1
        ELSE 0
    END) AS Null_Count
FROM R_Orders;

-- 14.5. Identify minimum and maximum Quantity
SELECT
    MIN(Quantity) AS Minimum_Quantity,
    MAX(Quantity) AS Maximum_Quantity
FROM R_Orders;

-- ------------------------------------------------------------
-- 15. Review sales data type, values, and precision.
-- ------------------------------------------------------------
-- 15.1. Verify Sales column datatype
SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'R_Orders'
    AND COLUMN_NAME = 'Sales';

-- 15.2. Identify minimum and maximum Sales
SELECT
    MIN(Sales) AS Minimum_Sales,
    MAX(Sales) AS Maximum_Sales
FROM R_Orders;

-- 15.3. Validate NULL Sales values
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Sales IS NULL THEN 1
        ELSE 0
    END) AS Null_Count
FROM R_Orders;

-- 15.4. Validate zero and negative Sales values
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Sales = 0 THEN 1
        ELSE 0
    END) AS Zero_Sales_Count,
    SUM(CASE
        WHEN Sales < 0 THEN 1
        ELSE 0
    END) AS Negative_Sales_Count
FROM R_Orders;

-- 15.5. Count distinct Sales values
SELECT
    COUNT(DISTINCT Sales) AS Distinct_Sales_Count
FROM R_Orders;

-- 15.6. Analyze Sales value distribution
SELECT
    Sales,
    COUNT(*) AS Record_Count
FROM R_Orders
GROUP BY Sales
ORDER BY Record_Count DESC;

-- 15.7. Count distinct Sales values after rounding
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT ROUND(Sales, 2)) AS Distinct_Rounded_Sales
FROM R_Orders;

-- 15.8. Identify Sales values with more than 2 decimal places
SELECT
    COUNT(*) AS Records_With_Extra_Decimals
FROM R_Orders
WHERE ABS(Sales - ROUND(Sales, 2)) > 0.000001;

-- 15.9. Identify minimum and maximum rounded Sales
SELECT
    MIN(ROUND(Sales, 2)) AS Minimum_Rounded_Sales,
    MAX(ROUND(Sales, 2)) AS Maximum_Rounded_Sales
FROM R_Orders;

-- 15.10. Validate NULL values after rounding Sales
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN ROUND(Sales, 2) IS NULL THEN 1
        ELSE 0
    END) AS Null_Rounded_Sales
FROM R_Orders;

-- 15.11. Identify zero Sales values after rounding
SELECT
    COUNT(*) AS Zero_Rounded_Sales_Count
FROM R_Orders
WHERE ROUND(Sales, 2) = 0;

-- 15.12. Identify negative Sales values after rounding
SELECT
    COUNT(*) AS Negative_Rounded_Sales_Count
FROM R_Orders
WHERE ROUND(Sales, 2) < 0;

-- ------------------------------------------------------------
-- 16. Review profit data type, values, and precision.
-- ------------------------------------------------------------
-- 16.1. Verify Profit column datatype
SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'R_Orders'
    AND COLUMN_NAME = 'Profit';

-- 16.2. Identify minimum and maximum Profit
SELECT
    MIN(Profit) AS Minimum_Profit,
    MAX(Profit) AS Maximum_Profit
FROM R_Orders;

-- 16.3. Validate NULL Profit values
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Profit IS NULL THEN 1
        ELSE 0
    END) AS Null_Count
FROM R_Orders;

-- 16.4. Validate zero and negative Profit values
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Profit = 0 THEN 1
        ELSE 0
    END) AS Zero_Profit_Count,
    SUM(CASE
        WHEN Profit < 0 THEN 1
        ELSE 0
    END) AS Negative_Profit_Count
FROM R_Orders;

-- 16.5. Count distinct Profit values
SELECT
    COUNT(DISTINCT Profit) AS Distinct_Profit_Count
FROM R_Orders;

-- 16.6. Analyze Profit value distribution
SELECT
    Profit,
    COUNT(*) AS Record_Count
FROM R_Orders
GROUP BY Profit
ORDER BY Record_Count DESC;

-- 16.7. Count distinct Profit values after rounding
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT ROUND(Profit, 2)) AS Distinct_Rounded_Profit
FROM R_Orders;

-- 16.8. Identify Profit values with more than 2 decimal places
SELECT
    COUNT(*) AS Records_With_Extra_Decimals
FROM R_Orders
WHERE ABS(Profit - ROUND(Profit, 2)) > 0.000001;

-- 16.9. Identify minimum and maximum rounded Profit
SELECT
    MIN(ROUND(Profit, 2)) AS Minimum_Rounded_Profit,
    MAX(ROUND(Profit, 2)) AS Maximum_Rounded_Profit
FROM R_Orders;

-- 16.10. Validate NULL values after rounding Profit
SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN ROUND(Profit, 2) IS NULL THEN 1
        ELSE 0
    END) AS Null_Rounded_Profit
FROM R_Orders;

-- 16.11. Identify zero Profit values after rounding
SELECT
    COUNT(*) AS Zero_Rounded_Profit_Count
FROM R_Orders
WHERE ROUND(Profit, 2) = 0;

-- 16.12. Identify negative Profit values after rounding
SELECT
    COUNT(*) AS Negative_Rounded_Profit_Count
FROM R_Orders
WHERE ROUND(Profit, 2) < 0;

-- ------------------------------------------------------------
-- END OF DATABASE AND DATA VALIDATION
-- ------------------------------------------------------------
