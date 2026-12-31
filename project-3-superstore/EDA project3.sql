-- EDA --

-- Number of Orders Per Customer --

SELECT
`Customer ID`,
COUNT(DISTINCT `Order ID`) AS Orders
FROM superstore_clean
GROUP BY `Customer ID`
ORDER BY Orders DESC;

-- Number of Products Per Order --

SELECT
`Order ID`,
COUNT(*) AS Products
FROM superstore_clean
GROUP BY `Order ID`
ORDER BY Products DESC;

-- Number of Orders Per State --

SELECT
State,
COUNT(DISTINCT `Order ID`) AS Orders
FROM superstore_clean
GROUP BY State
ORDER BY Orders DESC;

-- Number of Orders Per Region --

SELECT
Region,
COUNT(DISTINCT `Order ID`) AS Orders
FROM superstore_clean
GROUP BY Region
ORDER BY Orders DESC;

-- Number of Customers Per Segment --

SELECT
Segment,
COUNT(DISTINCT `Customer ID`) AS Customers
FROM superstore_clean
GROUP BY Segment;

-- Number of Products Per Category --

SELECT
Category,
COUNT(DISTINCT `Product ID`) AS Products
FROM superstore_clean
GROUP BY Category;

-- Number of Products Per Sub-Category --

SELECT
`Sub-Category`,
COUNT(DISTINCT `Product ID`) AS Products
FROM superstore_clean
GROUP BY `Sub-Category`
ORDER BY Products DESC;

-- Earliest Order --

SELECT MIN(`Order Date`) AS First_Order
FROM superstore_clean;

-- Latest Order --

SELECT MAX(`Order Date`) AS Last_Order
FROM superstore_clean;

-- Average Orders Per Customer --

SELECT
ROUND(
COUNT(DISTINCT `Order ID`)/
COUNT(DISTINCT `Customer ID`),2
) AS AvgOrdersPerCustomer
FROM superstore_clean;

--  Average Products Per Order --

SELECT
ROUND(AVG(ProductCount),2) AS AvgProducts
FROM
(
SELECT
`Order ID`,
COUNT(*) AS ProductCount
FROM superstore_clean
GROUP BY `Order ID`
) t;

-- Average Sales Per Order --

SELECT
ROUND(AVG(OrderSales),2)
FROM
(
SELECT
`Order ID`,
SUM(Sales) AS OrderSales
FROM superstore_clean
GROUP BY `Order ID`
) t;

-- Average Profit Per Order --

SELECT
ROUND(AVG(OrderProfit),2)
FROM
(
SELECT
`Order ID`,
SUM(Profit) AS OrderProfit
FROM superstore_clean
GROUP BY `Order ID`
) t;

-- Average Quantity Per Order --

SELECT
ROUND(AVG(OrderQty),2)
FROM
(
SELECT
`Order ID`,
SUM(Quantity) AS OrderQty
FROM superstore_clean
GROUP BY `Order ID`
) t;



-- Sales --

SELECT
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore_clean;

-- Average Sale --

SELECT
ROUND(AVG(Sales),2) AS Average_Sale
FROM superstore_clean;

-- Highest Sale --

SELECT
MAX(Sales) AS Highest_Sale
FROM superstore_clean;

-- Lowest Sale --

SELECT
MIN(Sales) AS Lowest_Sale
FROM superstore_clean;

-- Total Quantity Sold --

SELECT
SUM(Quantity) AS Total_Quantity
FROM superstore_clean;

-- Average Quantity Per Order --

SELECT
ROUND(AVG(Quantity),2)
FROM superstore_clean;

-- Sales by Category --

SELECT
Category,
ROUND(SUM(Sales),2) AS TotalSales
FROM superstore_clean
GROUP BY Category
ORDER BY TotalSales DESC;

-- Sales by Sub-Category --

SELECT
`Sub-Category`,
ROUND(SUM(Sales),2) AS TotalSales
FROM superstore_clean
GROUP BY `Sub-Category`
ORDER BY TotalSales DESC;

-- Sales by Region --

SELECT
Region,
ROUND(SUM(Sales),2) AS TotalSales
FROM superstore_clean
GROUP BY Region
ORDER BY TotalSales DESC;

-- Sales by State --

SELECT
State,
ROUND(SUM(Sales),2) AS TotalSales
FROM superstore_clean
GROUP BY State
ORDER BY TotalSales DESC;

-- Top 10 States --

SELECT
State,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY State
ORDER BY Sales DESC
LIMIT 10;

-- Bottom 10 States --

SELECT
State,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY State
ORDER BY Sales ASC
LIMIT 10;

-- Sales by City --

SELECT
City,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY City
ORDER BY Sales DESC;

-- Top 10 Cities --

SELECT
City,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY City
ORDER BY Sales DESC
LIMIT 10;

-- Bottom 10 Cities --

SELECT
City,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY City
ORDER BY Sales
LIMIT 10;

-- Sales by Segment --

SELECT
Segment,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY Segment
ORDER BY Sales DESC;

-- Sales by Ship Mode --

SELECT
`Ship Mode`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY `Ship Mode`
ORDER BY Sales DESC;

-- Sales by Customer --

SELECT
`Customer Name`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY `Customer Name`
ORDER BY Sales DESC;

-- Top 10 Customers --

SELECT
`Customer Name`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY `Customer Name`
ORDER BY Sales DESC
LIMIT 10;

-- Bottom 10 Customers --

SELECT
`Customer Name`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY `Customer Name`
ORDER BY Sales
LIMIT 10;

-- Sales by Product --

SELECT
`Product Name`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY `Product Name`
ORDER BY Sales DESC;

-- Top 10 Products --

SELECT
`Product Name`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY `Product Name`
ORDER BY Sales DESC
LIMIT 10;

-- Bottom 10 Products --

SELECT
`Product Name`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY `Product Name`
ORDER BY Sales
LIMIT 10;

-- Sales by Year --

SELECT
YEAR(`Order Date`) AS Year,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY YEAR(`Order Date`)
ORDER BY Year;

-- Sales by Month --

SELECT
MONTHNAME(`Order Date`) AS Month,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY MONTH(`Order Date`),
MONTHNAME(`Order Date`)
ORDER BY MONTH(`Order Date`);

-- Sales by Quarter --

SELECT
QUARTER(`Order Date`) AS Quarter,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY Quarter
ORDER BY Quarter;

-- Sales by Year and Month --

SELECT
YEAR(`Order Date`) AS Year,
MONTH(`Order Date`) AS Month,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY Year,Month
ORDER BY Year,Month;

-- Percentage of Sales by Category --

SELECT
Category,
ROUND(SUM(Sales),2) AS Sales,
ROUND(SUM(Sales)/(SELECT SUM(Sales) FROM superstore_clean)*100,2) AS Percentage
FROM superstore_clean
GROUP BY Category;

-- Average Sales by Category --

SELECT
Category,
ROUND(AVG(Sales),2) AS AverageSales
FROM superstore_clean
GROUP BY Category;

-- Average Sales by Region --

SELECT
Region,
ROUND(AVG(Sales),2) AS AverageSales
FROM superstore_clean
GROUP BY Region;

-- Average Sales by State --

SELECT
State,
ROUND(AVG(Sales),2) AS AverageSales
FROM superstore_clean
GROUP BY State
ORDER BY AverageSales DESC;

-- Average Sales by Customer --

SELECT
`Customer Name`,
ROUND(AVG(Sales),2) AS AverageSales
FROM superstore_clean
GROUP BY `Customer Name`
ORDER BY AverageSales DESC;

-- Number of Orders per Category --

SELECT
Category,
COUNT(DISTINCT `Order ID`) AS Orders
FROM superstore_clean
GROUP BY Category;

-- Number of Orders per Region --

SELECT
Region,
COUNT(DISTINCT `Order ID`) AS Orders
FROM superstore_clean
GROUP BY Region;

-- Number of Orders per Customer --

SELECT
`Customer Name`,
COUNT(DISTINCT `Order ID`) AS Orders
FROM superstore_clean
GROUP BY `Customer Name`
ORDER BY Orders DESC;

-- Running Sales Total --

SELECT
`Order Date`,
Sales,
SUM(Sales) OVER(
ORDER BY `Order Date`
) AS RunningTotal
FROM superstore_clean;

-- Daily Sales --

SELECT
`Order Date`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY `Order Date`
ORDER BY `Order Date`;

-- Top 20 Orders by Sales --

SELECT
`Order ID`,
ROUND(SUM(Sales),2) AS Sales
FROM superstore_clean
GROUP BY `Order ID`
ORDER BY Sales DESC
LIMIT 20;

-- Sales Distribution Summary --

SELECT
COUNT(*) AS Transactions,
ROUND(SUM(Sales),2) AS TotalSales,
ROUND(AVG(Sales),2) AS AvgSales,
ROUND(MIN(Sales),2) AS MinSales,
ROUND(MAX(Sales),2) AS MaxSales,
ROUND(STDDEV(Sales),2) AS StdDeviation
FROM superstore_clean;































































































