# SQL Data Analysis & Business Reporting Queries 🗄️

## Overview
This repository contains a collection of structured MSSQL scripts focused on querying, aggregating, and modeling relational datasets to answer business and analytical questions. Each script addresses a distinct domain—ranging from retail sales and customer orders to movie ratings and corporate department budgets.

## Repository Structure

### 1. Retail Sales Exploration (`01_Sales_Filtering_and_Sorting.sql`)
- **Dataset:** `Orders` table containing product categories, customer IDs, shipping dates, discounts, and profitability across multiple countries.
- **Analytical Focus:** Filtering unprofitable orders (`Profit < 0`), tracking unshipped orders (`ShipDate IS NULL`), evaluating discount tiers, and ranking high-value transactions across key markets (USA, UK, Germany).
- **SQL Techniques:** `SELECT`, `WHERE`, `AND/OR`, `BETWEEN`, `IN`, `LIKE`, `DISTINCT`, `IS NULL`, and `ORDER BY`.

### 2. Academic Performance Summary (`02_Student_Grades_Aggregation.sql`)
- **Dataset:** `student_grades_assignment` table tracking student enrollments and grades across courses and departments.
- **Analytical Focus:** Summarizing overall and course-level grade averages, identifying top-performing students (average grade > 80 across 4+ courses), and flagging departments with low average scores or high grade variance.
- **SQL Techniques:** Aggregate functions (`COUNT`, `AVG`, `MAX`, `MIN`), `GROUP BY`, and post-aggregation filtering with `HAVING`.

### 3. Movie Database & Ratings Analysis (`03_Movies_Joins_and_Unions.sql`)
- **Dataset:** Multi-table movie database consisting of `Movies`, `Ratings`, and `Credits`.
- **Analytical Focus:** Connecting movie budgets with user ratings and cast/crew credits, identifying unrated films, calculating average movie ratings, and combining records across tables.
- **SQL Techniques:** `INNER JOIN`, `LEFT JOIN`, `FULL OUTER JOIN`, `UNION`, `UNION ALL`, and type casting (`CAST`).

### 4. Corporate Pricing & Department Budgets (`04_Company_Subqueries_and_CTEs.sql`)
- **Dataset:** Relational tables covering `items`, `company`, `employees`, and `departments`.
- **Analytical Focus:** Comparing product prices against company-wide and overall market averages, identifying above-average department budgets, and analyzing employee distribution across departments.
- **SQL Techniques:** Correlated & non-correlated Subqueries (in `WHERE` and `HAVING`) and Common Table Expressions (`WITH` / CTEs).

### 5. Hardware Store Reporting Layer (`05_Hardware_Store_Views.sql`)
- **Dataset:** Normalized `hardware_store` relational schema (`customers`, `products`, `orders`, `shipments`, `payments`) built with Primary and Foreign Keys.
- **Analytical Focus:** Creating reusable database views for business reporting, including customer lifetime revenue, repeat buyers (3+ orders), daily order volume, payment method breakdown, order shipping status, and product price tiers (`budget`, `standard`, `premium`).
- **SQL Techniques:** Relational DDL (`CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`), `CREATE VIEW`, `JOIN`s, `GROUP BY`, and conditional logic (`CASE WHEN`).

## Tools Used
- Microsoft SQL Server (MSSQL)

