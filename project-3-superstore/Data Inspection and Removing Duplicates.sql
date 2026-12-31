CREATE TABLE superstore_clean AS
SELECT *
FROM superstore;


-- Duplicate Row IDs --

SELECT
`Row ID`,
COUNT(*) AS DuplicateCount
FROM superstore_clean
GROUP BY `Row ID`
HAVING COUNT(*) > 1;



-- Duplicate Order IDs --

SELECT
`Order ID`,
COUNT(*) AS NumberOfProducts
FROM superstore_clean
GROUP BY `Order ID`
ORDER BY NumberOfProducts DESC;



-- Exact Duplicate Records --

SELECT
`Order ID`,
`Order Date`,
`Ship Date`,
`Ship Mode`,
`Customer ID`,
`Customer Name`,
Segment,
Country,
City,
State,
`Postal Code`,
Region,
`Product ID`,
Category,
`Sub-Category`,
`Product Name`,
Sales,
Quantity,
Discount,
Profit,
COUNT(*) AS DuplicateCount
FROM superstore_clean
GROUP BY
`Order ID`,
`Order Date`,
`Ship Date`,
`Ship Mode`,
`Customer ID`,
`Customer Name`,
Segment,
Country,
City,
State,
`Postal Code`,
Region,
`Product ID`,
Category,
`Sub-Category`,
`Product Name`,
Sales,
Quantity,
Discount,
Profit
HAVING COUNT(*) > 1;



-- Adding Row Numbers to Detect Duplicates --

SELECT *,
ROW_NUMBER() OVER(
PARTITION BY
`Order ID`,
`Order Date`,
`Ship Date`,
`Ship Mode`,
`Customer ID`,
`Customer Name`,
Segment,
Country,
City,
State,
`Postal Code`,
Region,
`Product ID`,
Category,
`Sub-Category`,
`Product Name`,
Sales,
Quantity,
Discount,
Profit
ORDER BY `Row ID`
) AS row_num
FROM superstore_clean;



-- Storing Duplicate Check in a CTE --

WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY
`Order ID`,
`Order Date`,
`Ship Date`,
`Ship Mode`,
`Customer ID`,
`Customer Name`,
Segment,
Country,
City,
State,
`Postal Code`,
Region,
`Product ID`,
Category,
`Sub-Category`,
`Product Name`,
Sales,
Quantity,
Discount,
Profit
ORDER BY `Row ID`
) AS row_num
FROM superstore_clean
)

SELECT *
FROM duplicate_cte
WHERE row_num > 1;



-- Deleting Duplicate Records --

DELETE
FROM superstore_clean
WHERE `Row ID` IN
(
SELECT `Row ID`
FROM
(
SELECT
`Row ID`,
ROW_NUMBER() OVER(
PARTITION BY
`Order ID`,
`Order Date`,
`Ship Date`,
`Ship Mode`,
`Customer ID`,
`Customer Name`,
Segment,
Country,
City,
State,
`Postal Code`,
Region,
`Product ID`,
Category,
`Sub-Category`,
`Product Name`,
Sales,
Quantity,
Discount,
Profit
ORDER BY `Row ID`
) AS row_num
FROM superstore_clean
) duplicates
WHERE row_num > 1
);

SELECT
COUNT(*) AS DuplicateRows
FROM
(
SELECT
COUNT(*) AS cnt
FROM superstore_clean
GROUP BY
`Order ID`,
`Order Date`,
`Ship Date`,
`Ship Mode`,
`Customer ID`,
`Customer Name`,
Segment,
Country,
City,
State,
`Postal Code`,
Region,
`Product ID`,
Category,
`Sub-Category`,
`Product Name`,
Sales,
Quantity,
Discount,
Profit
HAVING COUNT(*) > 1
) x;

-- Customer ID --

SELECT
`Customer ID`,
COUNT(*)
FROM superstore_clean
GROUP BY `Customer ID`
ORDER BY COUNT(*) DESC;



-- Customer Name --

SELECT
`Customer Name`,
COUNT(*)
FROM superstore_clean
GROUP BY `Customer Name`
ORDER BY COUNT(*) DESC;



-- Product ID --

SELECT
`Product ID`,
COUNT(*)
FROM superstore_clean
GROUP BY `Product ID`
ORDER BY COUNT(*) DESC;



-- Product Name --

SELECT
`Product Name`,
COUNT(*)
FROM superstore_clean
GROUP BY `Product Name`
ORDER BY COUNT(*) DESC;




-- City --

SELECT
City,
COUNT(*)
FROM superstore_clean
GROUP BY City
ORDER BY COUNT(*) DESC;



-- State -- 

SELECT
State,
COUNT(*)
FROM superstore_clean
GROUP BY State
ORDER BY COUNT(*) DESC;



-- Region --

SELECT
Region,
COUNT(*)
FROM superstore_clean
GROUP BY Region
ORDER BY COUNT(*) DESC;



-- Category --

SELECT
Category,
COUNT(*)
FROM superstore_clean
GROUP BY Category;



-- Sub-Category -- 

SELECT
`Sub-Category`,
COUNT(*)
FROM superstore_clean
GROUP BY `Sub-Category`;



-- Segment -- 

SELECT
Segment,
COUNT(*)
FROM superstore_clean
GROUP BY Segment;



-- Ship Mode --

SELECT
`Ship Mode`,
COUNT(*)
FROM superstore_clean
GROUP BY `Ship Mode`;



-- Country --

SELECT
Country,
COUNT(*)
FROM superstore_clean
GROUP BY Country;



-- Final Row Count After Cleaning --

SELECT COUNT(*)
FROM superstore_clean;

SELECT *
FROM superstore_clean;











