# Retail Sales & Profitability Analysis

An end-to-end data analytics portfolio project using the Superstore sample dataset to analyze sales performance, profitability, discount impact, customer trends, and product-level losses.

## Dashboard

### Sales Overview

![Sales Overview](05_PowerBI_Dashboard/Sales_Overview.png)

### Profitability Analysis

![Profitability Analysis](05_PowerBI_Dashboard/Profitability_Analysis.png)

## Business Problem

The business needs a better understanding of its sales performance and profitability. Although sales are strong, some products and sub-categories generate losses.

This project analyzes sales trends, product performance, regional results, and discount patterns to identify areas for business improvement.

## Project Objectives

- Analyze overall sales and profit performance.
- Identify high-performing and low-performing regions.
- Evaluate product and category profitability.
- Analyze yearly and monthly sales trends.
- Understand the relationship between discounts and profitability.
- Identify loss-making sub-categories and products.

## Key Performance Indicators (KPIs)

| KPI | Value |
|---|---:|
| Total Sales | $2.33M |
| Total Profit | $292.3K |
| Total Orders | 5,111 |
| Unique Customers | 804 |
| Average Order Value (AOV) | $455.20 |
| Profit Margin | 12.56% |
| Return Rate | 5.79% |

## Key Findings

- **Technology** generates the highest sales and profit among the three categories.
- **Furniture** generates approximately $0.75M in sales but only around $20K in profit.
- **Tables (-$18K), Bookcases (-$4K), and Supplies (-$1K)** are loss-making sub-categories.
- **Medium and High discount groups** show negative overall profit.
- **West** leads all regions in sales and profit.
- **Home Office** has the highest segment profit margin at 14.02%.
- Sales increased by **21.44% in 2026** compared with 2025.
- **296 out of 5,111 orders** were returned, giving a return rate of 5.79%.
- SQL analysis identified **300 loss-making products**.

## Recommendations

- Review pricing and discount practices for loss-making sub-categories, especially Tables and Bookcases.
- Reassess Medium and High discount levels to understand their relationship with negative profit.
- Monitor product-level profitability to identify products consistently generating losses.
- Review regional and segment performance to identify opportunities for improvement.

## Tools & Technologies

- **SQL Server:** Data validation, business analysis, joins, CTEs, subqueries, and window functions.
- **Microsoft Excel:** Data inspection, data quality checks, pivot tables, and analysis.
- **Power BI:** Interactive two-page dashboard and business visualizations.
- **GitHub:** Version control, project documentation, and portfolio management.

## SQL Highlights

### Loss-Making Sub-Categories

```sql
SELECT
    Sub_Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.R_Orders
GROUP BY Sub_Category
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;
```

### Top 5 Customers in Each Segment

```sql
WITH Customer_Sales AS
(
    SELECT
        Customer_ID,
        Customer_Name,
        Segment,
        SUM(Sales) AS Total_Sales
    FROM dbo.R_Orders
    GROUP BY Customer_ID, Customer_Name, Segment
),
Customer_Ranking AS
(
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY Segment
               ORDER BY Total_Sales DESC
           ) AS Customer_Rank
    FROM Customer_Sales
)
SELECT *
FROM Customer_Ranking
WHERE Customer_Rank <= 5
ORDER BY Segment, Customer_Rank;
```

## Project Structure

```text
Retail-Sales-Profitability-Analysis/
│
├── 01_Business_Requirements/
│   └── BRD_Retail_Sales_Profitability_Analysis.docx
│
├── 02_Dataset/
│   ├── Raw_Data/
│   └── Cleaned_Data/
│
├── 03_SQL_Analysis/
│   └── SQL_Analysis/
│       ├── 01_Database_Setup_and_Validation.sql
│       ├── 02_Business_Analysis.sql
│       ├── 03_Sales_Profitability.sql
│       ├── 04_JOIN_Analysis.sql
│       └── 05_Advanced_Analysis.sql
│
├── 04_Excel_Analysis/
│   └── Retail_Sales_Excel_Analysis.xlsx
│
├── 05_PowerBI_Dashboard/
│   ├── Retail_Sales_Analysis.pbix
│   ├── Sales_Overview.png
│   ├── Profitability_Analysis.png
│   └── Retail_Sales_Dashboard.png
│
├── 06_Insights_and_Conclusion/
│   └── Final Business Insights and Recommendations
│
├── .gitignore
└── README.md
```

## Limitations

- This is a portfolio project using a sample dataset, not actual company data.
- The observed relationship between discounts and losses does not prove that discounts caused the losses.
- The analysis is based on the available dataset fields and time period.

## Project Status

SQL analysis, Excel analysis, Power BI dashboard, and project documentation have been completed. The project has been uploaded to GitHub for portfolio presentation.
