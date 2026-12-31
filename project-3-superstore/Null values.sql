-- NULL Values in Every Column --

SELECT
SUM(`Row ID` IS NULL) AS RowID,
SUM(`Order ID` IS NULL) AS OrderID,
SUM(`Order Date` IS NULL) AS OrderDate,
SUM(`Ship Date` IS NULL) AS ShipDate,
SUM(`Customer ID` IS NULL) AS CustomerID,
SUM(`Customer Name` IS NULL) AS CustomerName,
SUM(Segment IS NULL) AS Segment,
SUM(Country IS NULL) AS Country,
SUM(City IS NULL) AS City,
SUM(State IS NULL) AS State,
SUM(`Postal Code` IS NULL) AS PostalCode,
SUM(Region IS NULL) AS Region,
SUM(`Product ID` IS NULL) AS ProductID,
SUM(Category IS NULL) AS Category,
SUM(`Sub-Category` IS NULL) AS SubCategory,
SUM(`Product Name` IS NULL) AS ProductName,
SUM(Sales IS NULL) AS Sales,
SUM(Quantity IS NULL) AS Quantity,
SUM(Discount IS NULL) AS Discount,
SUM(Profit IS NULL) AS Profit
FROM superstore_clean;



SELECT *
FROM superstore_clean
WHERE `Order ID` IS NULL
OR `Customer ID` IS NULL
OR `Product ID` IS NULL;



SELECT *
FROM superstore_clean
WHERE
`Order ID` IS NULL
AND `Customer ID` IS NULL
AND `Product ID` IS NULL
AND Sales IS NULL
AND Quantity IS NULL;



















