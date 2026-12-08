# Global Fashion Retail Sales Analysis | MySQL

## Project Overview

This project focuses on analyzing global fashion retail data using MySQL to uncover business insights related to revenue trends, product performance, customer purchasing behavior, store operations, employee performance, and discount strategies.

The project involves relational data modelling, SQL query development, and business-driven analysis to transform raw retail data into meaningful insights that support data-driven decision-making.

## Business Problem

Retail businesses generate large volumes of data across sales transactions, products, customers, stores, employees, and promotional activities.

Analyzing these interconnected datasets is essential for understanding revenue performance, identifying top-performing products and customers, evaluating store performance, and assessing discount strategies.

This project uses MySQL to explore retail business data and answer key business questions through structured SQL queries and relational data analysis.

## Project Objectives

- Analyze overall revenue and transaction performance.
- Identify top-performing products and product categories.
- Examine monthly sales and revenue trends.
- Explore customer purchasing patterns and revenue contribution.
- Evaluate store-level performance.
- Analyze employee-associated sales performance.
- Investigate discount strategies and their relationship with sales.
- Develop a relational data model to organize interconnected retail datasets.
- Generate actionable business insights using SQL.

## Tools & Technologies

- **MySQL** – Database management and SQL analysis
- **SQL** – Data querying, transformation, and analysis
- **ER Diagram** – Database relationship visualization
- **Relational Data Modeling** – Structuring interconnected datasets

## SQL Concepts & Techniques

The project applies the following SQL concepts:

- Database creation and table management
- Primary keys and foreign key relationships
- Entity Relationship (ER) diagram
- INNER JOIN and relational joins
- Aggregate functions (SUM, AVG, COUNT)
- GROUP BY and ORDER BY
- Subqueries
- Date functions (DATE_FORMAT)
- Sorting and ranking using ORDER BY and LIMIT
- Multi-table joins for business analysis

## Key Performance Indicators (KPIs)

The overall transaction analysis returned the following results:

| Metric | Result |
|---|---:|
| Total Transaction Records | 186,968 |
| Total Revenue | 10,395,362.00 |
| Average Revenue per Record | 55.60 |

**Revenue Calculation:**

`SUM(Quantity * Unit_Price)`

**Average Revenue Calculation:**

`Total Revenue / COUNT(*)`

## Business Analysis & Key Findings

### 1. Overall Revenue Performance

- Analyzed 186,968 transaction records.
- Generated total revenue of 10,395,362.00.
- Average revenue per transaction record was 55.60.

### 2. Monthly Sales Trend Analysis

Analyzed monthly transaction volumes and revenue using SQL date functions and aggregation.

| Month (2023) | Transactions | Revenue |
|---|---:|---:|
| February | 7,437 | 303,696.00 |
| March | 19,376 | 1,095,838.00 |
| April | 14,275 | 861,026.50 |
| May | 16,656 | 956,567.00 |
| June | 9,212 | 551,452.50 |
| July | 12,963 | 701,398.50 |
| August | 7,580 | 414,931.00 |
| September | 26,621 | 1,543,514.50 |
| October | 19,429 | 1,085,435.00 |
| November | 15,024 | 884,002.50 |
| December | 20,897 | 1,253,488.00 |

**Key Finding:**
- September recorded the highest revenue among the displayed months at 1,543,514.50, supported by 26,621 transaction records.
- February recorded the lowest revenue among the displayed months at 303,696.00.

### 3. Product Performance Analysis

Identified the top five products based on total revenue.

| Product ID | Product | Revenue |
|---|---|---:|
| 69 | Men's Blazer With Lapel Details | 2,151.00 |
| 112 | Knitting And Long Skirt Set Set | 1,553.50 |
| 17 | Classic Men's Blazer Of Tailoring | 1,464.00 |
| 324 | Luxurious White Nylon With Zipper | 1,426.00 |
| 142 | Stripped Green Polyester With Loop | 1,382.00 |

**Key Finding:**
Men's Blazer With Lapel Details ranked first among the displayed products, generating 2,151.00 in revenue.

### 4. Product Category Analysis

Compared total revenue across product categories.

| Product Category | Total Revenue |
|---|---:|
| Feminine | 56,272.50 |
| Masculine | 53,083.50 |
| Children | 12,031.50 |

**Key Findings:**
- Feminine products generated the highest category revenue of 56,272.50.
- Masculine products followed with 53,083.50.
- Children's products recorded 12,031.50.

### 5. Product Profitability Analysis

Calculated product-level profit using production cost and quantity.

**Profit Calculation:**

`SUM((Unit_Price - Production_Cost) * Quantity)`

Top five products by calculated profit:

| Product ID | Product | Total Profit |
|---|---|---:|
| 69 | Men's Blazer With Lapel Details | 1,728.60 |
| 142 | Stripped Green Polyester With Loop | 1,112.96 |
| 324 | Luxurious White Nylon With Zipper | 980.22 |
| 17 | Classic Men's Blazer Of Tailoring | 851.85 |
| 79 | Striking Beige Cotton With Pockets | 846.15 |

**Key Finding:**
Men's Blazer With Lapel Details ranked first in both revenue and calculated product profit among the displayed top-five results.

### 6. Store Performance Analysis

Analyzed store-level revenue and transaction volume.

| Store | Location | Revenue | Transactions |
|---|---|---:|---:|
| Store New York | New York, United States | 10,395,362.00 | 186,968 |

**Key Finding:**
The store-level query returned Store New York with 10,395,362.00 in revenue across 186,968 transaction records.

### 7. Customer Revenue Analysis

Identified the top five customers based on total revenue.

| Customer | Invoices | Total Revenue |
|---|---:|---:|
| Kathleen Cross | 13 | 1,961.50 |
| Valerie Palmer | 8 | 1,774.00 |
| Nancy Thomas | 8 | 1,746.00 |
| Jason Kidd | 5 | 1,708.50 |
| Shawn Singh | 2 | 1,684.50 |

**Key Finding:**
Kathleen Cross ranked first among the displayed customers, with 13 invoices and 1,961.50 in total revenue.

### 8. Employee Performance Analysis

Analyzed employee-associated revenue and invoice counts.

Top five employees based on total revenue:

| Employee | Total Invoices | Total Revenue |
|---|---:|---:|
| Kevin Dawson | 14,786 | 1,175,187.50 |
| Regina Nelson | 14,764 | 1,168,383.50 |
| Edward Hicks | 14,823 | 1,161,835.00 |
| Melissa Wilson | 14,689 | 1,161,552.50 |
| Jeffery Carlson | 14,747 | 1,154,131.00 |

**Key Finding:**
Kevin Dawson recorded the highest employee-associated revenue among the displayed results, at 1,175,187.50.

### 9. Discount Strategy Analysis

Analyzed revenue and invoice volume across different discount percentages.

| Discount | Invoices | Reported Revenue |
|---|---:|---:|
| 45% | 7,304 | 17,838,887.50 |
| 25% | 4,158 | 10,467,780.00 |
| 35% | 5,158 | 9,589,035.00 |
| 40% | 3,545 | 7,263,216.00 |
| 20% | 3,659 | 6,499,260.00 |
| 50% | 2,846 | 1,187,897.50 |
| 60% | 686 | 310,102.50 |

**Key Findings:**
- The 45% discount group recorded the highest reported revenue of 17,838,887.50.
- The 60% discount group recorded the lowest reported revenue of 310,102.50.
- The 45% discount group also had the highest invoice count among the displayed discount groups.

**Analytical Note:** The reported discount-level revenue values exceed the overall revenue KPI. These results require reconciliation of the discount join logic and revenue calculation before drawing definitive conclusions about discount effectiveness.

## Business Recommendations

Based on the analytical areas explored:

- **Product Strategy:** Focus on products generating strong revenue and profit while monitoring product-level profitability.
- **Category Planning:** Evaluate the performance of Feminine and Masculine categories to identify growth opportunities.
- **Sales Planning:** Use monthly revenue trends to support inventory and sales planning.
- **Customer Strategy:** Study high-value customer purchasing patterns to improve retention.
- **Employee Analysis:** Evaluate employee-associated sales metrics to understand sales distribution.
- **Discount Optimization:** Validate discount-level revenue calculations before making promotional decisions.

## Conclusion

This project demonstrates the application of MySQL and relational database concepts to retail business analysis.

By analyzing interconnected retail datasets and applying SQL techniques such as joins, aggregations, date functions, and multi-table queries, the project explores revenue trends, product profitability, customer contribution, employee-associated sales, and discount performance.

The analysis translates raw retail data into structured business findings and demonstrates how SQL can support data-driven decision-making.

---

**Project Category:** SQL Analytics | Retail Analytics | MySQL | Data Analysis
