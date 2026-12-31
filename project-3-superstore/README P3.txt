Superstore Sales Analysis Using SQL

- Project Overview

This project demonstrates a complete SQL data cleaning and exploratory data analysis (EDA) workflow using the **Superstore** dataset. The objective is to transform raw sales data into a clean, reliable dataset and uncover meaningful business insights through SQL queries.

The project covers every stage of the data analysis process, including data cleaning, validation, and business-oriented exploration. It is designed to showcase SQL proficiency and analytical thinking for a data analytics portfolio.



- Dataset Information

The dataset contains transactional sales records from a retail superstore.

- Dataset Features

* Order Information
* Customer Information
* Product Information
* Geographic Information
* Shipping Information
* Sales Metrics
* Profit Metrics
* Discounts

- Columns

* Row ID
* Order ID
* Order Date
* Ship Date
* Ship Mode
* Customer ID
* Customer Name
* Segment
* Country
* City
* State
* Postal Code
* Region
* Product ID
* Category
* Sub-Category
* Product Name
* Sales
* Quantity
* Discount
* Profit



- Objectives

This project aims to:

* Clean and prepare raw sales data
* Identify and remove duplicate records
* Standardize inconsistent values
* Handle missing and blank values
* Validate data quality
* Explore sales and profit performance
* Analyze customer purchasing behavior
* Evaluate regional performance
* Discover high-performing and low-performing products
* Generate business insights using SQL



- Tools Used

* **MySQL 8**
* MySQL Workbench
* SQL Window Functions
* Common Table Expressions (CTEs)
* Aggregate Functions
* Date Functions



- Data Cleaning Process

The data cleaning process consisted of several stages.

1. Data Inspection

* Examined table structure
* Verified data types
* Counted total records
* Reviewed dataset contents

2. Duplicate Removal

* Identified duplicate records
* Removed duplicates using ROW_NUMBER()
* Validated duplicate removal

3. Data Standardization

* Trimmed whitespace
* Standardized text values
* Corrected data types
* Standardized date formats
* Standardized postal codes

4. Missing Value Handling

* Checked for NULL values
* Identified blank values
* Replaced blank strings with NULL where appropriate
* Removed invalid records

5. Data Validation

* Checked negative sales
* Checked negative quantities
* Validated discounts
* Verified shipping dates
* Verified categorical values



- Exploratory Data Analysis (EDA)

The EDA was divided into multiple sections.

- Dataset Overview

* Total records
* Total orders
* Total customers
* Total products
* Dataset duration
* Geographic coverage

- Sales Analysis

* Total Sales
* Average Sales
* Sales by Category
* Sales by Sub-Category
* Sales by Region
* Sales by State
* Sales by City
* Sales by Customer
* Sales by Product
* Sales by Ship Mode
* Sales by Segment
* Monthly Sales
* Quarterly Sales
* Yearly Sales
* Running Total Sales

- Profit Analysis

* Total Profit
* Average Profit
* Highest Profit
* Largest Loss
* Profit by Product
* Profit by Category
* Profit by Region
* Profit by Customer
* Profit Margin

- Customer Analysis

* Customer Rankings
* Top Customers
* Repeat Customers
* Customer Lifetime Sales
* Customer Lifetime Profit
* Average Order Value

- Product Analysis

* Top Selling Products
* Lowest Selling Products
* Product Performance
* Product Rankings
* Category Performance
* Sub-Category Performance

- Regional Analysis

* State Performance
* City Performance
* Regional Sales
* Regional Profit
* Geographic Rankings

- Shipping Analysis

* Sales by Ship Mode
* Profit by Ship Mode
* Shipping Performance

- Discount Analysis

* Discount Distribution
* Discount Impact on Profit
* High Discount Products

- Advanced SQL Analysis

* Window Functions
* Ranking
* Running Totals
* Rolling Averages
* CTEs
* CASE Statements
* Aggregate Analysis



- SQL Concepts Demonstrated

* SELECT
* WHERE
* ORDER BY
* GROUP BY
* HAVING
* CASE
* Aggregate Functions
* Subqueries
* Common Table Expressions (CTEs)
* Window Functions
* ROW_NUMBER()
* RANK()
* DENSE_RANK()
* SUM() OVER()
* AVG() OVER()
* Date Functions
* String Functions
* Data Type Conversion
* Data Cleaning Techniques



- Business Questions Answered

The project answers questions such as:

* Which product categories generate the highest sales?
* Which sub-categories are the most profitable?
* Which customers generate the most revenue?
* Which states contribute the highest sales?
* Which cities perform the best?
* Which regions are the most profitable?
* Which products generate losses?
* How do discounts affect profitability?
* Which shipping modes generate the most sales?
* How have sales changed over time?
* What are the top-selling products?
* Which customer segment contributes the most revenue?



- Key Skills Demonstrated

* SQL Data Cleaning
* Data Validation
* Exploratory Data Analysis
* Business Intelligence
* Data Aggregation
* Window Functions
* CTEs
* Analytical Thinking
* Retail Sales Analytics



- Project Structure

```
Superstore-SQL-Project/
│
├── Data/
│   └── Superstore.csv
│
├── SQL/
│   ├── 01_Data_Cleaning.sql
│   ├── 02_EDA_Dataset_Overview.sql
│   ├── 03_EDA_Sales.sql
│   ├── 04_EDA_Profit.sql
│   ├── 05_EDA_Customers.sql
│   ├── 06_EDA_Products.sql
│   ├── 07_EDA_Regions.sql
│   ├── 08_EDA_Discounts.sql
│   └── 09_Advanced_SQL.sql
│
├── README.md
```



- Key Findings

* Technology generated the highest overall sales.
* The West region produced the highest revenue.
* A small group of customers contributed a significant share of total sales.
* Some products generated high sales but negative profits due to heavy discounts.
* Sales showed seasonal increases during the fourth quarter.
* Office Supplies had the largest transaction volume.
* High discounts were associated with lower profit margins.





- Conclusion

This project demonstrates an end-to-end SQL workflow for retail sales analysis, starting with raw transactional data and progressing through data cleaning, validation, and exploratory data analysis. By applying SQL techniques such as joins, aggregate functions, CTEs, and window functions, the project uncovers valuable insights into sales performance, profitability, customer behavior, product performance, and regional trends. 