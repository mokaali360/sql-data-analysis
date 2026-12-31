SQL Data Cleaning & Exploratory Data Analysis (EDA) - Layoffs Dataset

- Project Overview

This project demonstrates a complete SQL data analytics workflow using a real-world layoffs dataset. The goal was to transform raw data into a clean, analysis-ready dataset and then perform an in-depth exploratory data analysis (EDA) to uncover trends and business insights.

The entire project was completed using MySQL, showcasing SQL skills commonly required for Data Analyst positions.



- Objectives

* Clean and prepare raw data for analysis.
* Remove duplicate records.
* Standardize inconsistent values.
* Handle missing and blank data.
* Perform exploratory data analysis (EDA).
* Identify trends in layoffs across companies, industries, countries, and time.
* Produce business insights using SQL.



Dataset

The dataset contains information about company layoffs from various industries around the world.

- Columns

* Company
* Location
* Industry
* Total Laid Off
* Percentage Laid Off
* Date
* Stage
* Country
* Funds Raised (Millions)



- Technologies Used

* MySQL 8.0
* SQL Window Functions
* Common Table Expressions(CTEs)
* Aggregate Functions
* Joins
* Date Functions
* Git & GitHub


- Part 1: Data Cleaning

A separate staging table was created to preserve the original dataset.

The following cleaning steps were performed:

1. Remove Duplicates

* Created a staging table.
* Used `ROW_NUMBER()` to identify duplicate records.
* Deleted duplicate rows.

2. Standardize Data

* Trimmed leading and trailing spaces.
* Standardized inconsistent industry names.
* Standardized country names.
* Converted text dates into SQL DATE format.

3. Handle Missing Values

* Converted blank values to NULL.
* Filled missing industries using matching company records.
* Removed rows containing no layoff information.

4. Remove Unnecessary Columns

* Deleted helper columns used during the cleaning process.


- Part 2: Exploratory Data Analysis (EDA)

The cleaned dataset was analyzed using SQL queries to answer business questions such as:

* How many companies experienced layoffs?
* Which companies had the largest layoffs?
* Which industries were affected the most?
* Which countries experienced the highest layoffs?
* How did layoffs change over time?
* Which companies laid off 100% of their workforce?
* Which funding stages experienced the most layoffs?
* What are the monthly and yearly layoff trends?
* Which companies had repeated layoff events?



- SQL Concepts Used

This project demonstrates the use of:

* SELECT
* WHERE
* ORDER BY
* GROUP BY
* HAVING
* Aggregate Functions (`SUM`, `AVG`, `COUNT`, `MIN`, `MAX`)
* CASE Statements
* Window Functions

  * `ROW_NUMBER()`
  * `DENSE_RANK()`
  * `SUM() OVER()`
* Common Table Expressions (CTEs)
* Date Functions
* String Functions
* UPDATE
* DELETE
* ALTER TABLE
* INSERT INTO
* CREATE TABLE



- Key Insights

Some of the findings from the analysis include:

* Certain technology companies experienced significantly larger layoffs than others.
* Layoffs peaked during specific months and years.
* The Technology and Consumer sectors recorded some of the highest layoff totals.
* The United States accounted for the largest number of layoffs.
* Several companies laid off 100% of their workforce, indicating complete shutdowns.
* Layoff activity varied considerably by funding stage.
* Some companies experienced multiple rounds of layoffs over time.



- Project Structure


Layoffs-SQL-Project/

│
├── Data/
│   └── layoffs.csv
│
├── SQL/
│   ├── 01_Data_Cleaning.sql
│   ├── 02_EDA.sql
│
├── README.md




- Skills Demonstrated

* Data Cleaning
* Data Transformation
* Exploratory Data Analysis
* SQL Query Optimization
* Window Functions
* Business Analysis
* Problem Solving
* Data Preparation




- Conclusion

This project demonstrates an end-to-end SQL workflow, beginning with raw data cleaning and ending with business-focused exploratory analysis. It highlights practical SQL techniques used by data analysts in real-world scenarios, including data preparation, aggregation, trend analysis, ranking, and business reporting.
