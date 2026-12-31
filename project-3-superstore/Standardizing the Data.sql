select*
from superstore_clean;

-- Removing Leading and Trailing Spaces --

-- Customer Name --

UPDATE superstore_clean
SET `Customer Name` = TRIM(`Customer Name`);

SELECT DISTINCT `Customer Name`
FROM superstore_clean;



-- Customer ID --

UPDATE superstore_clean
SET `Customer ID` = TRIM(`Customer ID`);

SELECT DISTINCT `Customer ID`
FROM superstore_clean;



-- Order ID --

UPDATE superstore_clean
SET `Order ID` = TRIM(`Order ID`);

SELECT DISTINCT `Order ID`
FROM superstore_clean;



-- Product ID --

UPDATE superstore_clean
SET `Product ID` = TRIM(`Product ID`);

SELECT DISTINCT `Product ID`
FROM superstore_clean;



-- Product Name --

UPDATE superstore_clean
SET `Product Name` = TRIM(`Product Name`);

SELECT DISTINCT `Product Name`
FROM superstore_clean;



-- Ship Mode --

UPDATE superstore_clean
SET `Ship Mode` = TRIM(`Ship Mode`);

SELECT DISTINCT `Ship Mode`
FROM superstore_clean;



-- Segment --

UPDATE superstore_clean
SET Segment = TRIM(Segment);

SELECT DISTINCT Segment
FROM superstore_clean;



-- Country --

UPDATE superstore_clean
SET Country = TRIM(Country);

SELECT DISTINCT Country
FROM superstore_clean;



-- City --

UPDATE superstore_clean
SET City = TRIM(City);

SELECT DISTINCT City
FROM superstore_clean
ORDER BY City;



-- State --

UPDATE superstore_clean
SET State = TRIM(State);

SELECT DISTINCT State
FROM superstore_clean
ORDER BY State;



-- Region --

UPDATE superstore_clean
SET Region = TRIM(Region);

SELECT DISTINCT Region
FROM superstore_clean;



-- Category --

UPDATE superstore_clean
SET Category = TRIM(Category);

SELECT DISTINCT Category
FROM superstore_clean;



-- Sub-Category --

UPDATE superstore_clean
SET `Sub-Category` = TRIM(`Sub-Category`);

SELECT DISTINCT `Sub-Category`
FROM superstore_clean
ORDER BY `Sub-Category`;



-- Standardize Capitalization --

-- Segment --

SELECT DISTINCT Segment
FROM superstore_clean;

UPDATE superstore_clean
SET Segment =
CASE
WHEN LOWER(Segment)='consumer' THEN 'Consumer'
WHEN LOWER(Segment)='corporate' THEN 'Corporate'
WHEN LOWER(Segment)='home office' THEN 'Home Office'
ELSE Segment
END;

SELECT DISTINCT Segment
FROM superstore_clean;



-- Region --

SELECT DISTINCT Region
FROM superstore_clean;

UPDATE superstore_clean
SET Region =
CASE
WHEN LOWER(Region)='west' THEN 'West'
WHEN LOWER(Region)='east' THEN 'East'
WHEN LOWER(Region)='south' THEN 'South'
WHEN LOWER(Region)='central' THEN 'Central'
ELSE Region
END;

SELECT DISTINCT Region
FROM superstore_clean;



-- Category --

SELECT DISTINCT Category
FROM superstore_clean;

UPDATE superstore_clean
SET Category =
CASE
WHEN LOWER(Category)='furniture' THEN 'Furniture'
WHEN LOWER(Category)='office supplies' THEN 'Office Supplies'
WHEN LOWER(Category)='technology' THEN 'Technology'
ELSE Category
END;

SELECT DISTINCT Category
FROM superstore_clean;




-- Standardizing Dates --

SELECT `ship date`
FROM superstore_clean
LIMIT 20;

UPDATE superstore_clean
SET `Order Date` =
STR_TO_DATE(`Order Date`, '%d-%m-%Y');

ALTER TABLE superstore_clean
MODIFY COLUMN `Order Date` DATE;

DESCRIBE superstore_clean;


SELECT DISTINCT `Order Date`
FROM superstore_clean
LIMIT 20;

SHOW CREATE TABLE superstore_clean;

SELECT `Ship Date`
FROM superstore_clean
LIMIT 20;

UPDATE superstore_clean
SET `Ship Date` =
DATE_FORMAT(
STR_TO_DATE(`Ship Date`, '%d-%m-%Y'),
'%Y-%m-%d'
);

ALTER TABLE superstore_clean
MODIFY COLUMN `Ship Date` DATE;

-- Standardizing Numeric Columns --

-- Sales --

ALTER TABLE superstore_clean
MODIFY Sales DECIMAL(10,2);

SELECT Sales
FROM superstore_clean
LIMIT 10;



-- Profit --

SELECT Profit
FROM superstore_clean
LIMIT 10;



-- Discount --

ALTER TABLE superstore_clean
MODIFY Discount DECIMAL(5,2);

SELECT Discount
FROM superstore_clean
LIMIT 10;



-- Quantity --

ALTER TABLE superstore_clean
MODIFY Quantity INT;

SELECT Quantity
FROM superstore_clean
LIMIT 10;



-- Postal Code --

ALTER TABLE superstore_clean
MODIFY COLUMN `Postal Code` VARCHAR(10);

SELECT `Postal Code`
FROM superstore_clean
LIMIT 20;



-- Results --

SELECT
`Ship Mode`,
COUNT(*)
FROM superstore_clean
GROUP BY `Ship Mode`;

SELECT
Segment,
COUNT(*)
FROM superstore_clean
GROUP BY Segment;

SELECT
Category,
COUNT(*)
FROM superstore_clean
GROUP BY Category;

SELECT
Region,
COUNT(*)
FROM superstore_clean
GROUP BY Region;

SELECT
State,
COUNT(*)
FROM superstore_clean
GROUP BY State
ORDER BY State;

SELECT
City,
COUNT(*)
FROM superstore_clean
GROUP BY City
ORDER BY City;

SELECT
`Sub-Category`,
COUNT(*)
FROM superstore_clean
GROUP BY `Sub-Category`
ORDER BY `Sub-Category`;




































































