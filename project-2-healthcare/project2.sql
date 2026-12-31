SELECT *
FROM healthcare_dataset;

CREATE TABLE healthcare_clean
AS
SELECT *
FROM healthcare_dataset;

SELECT *
FROM healthcare_clean;

-- removing duplicates --

SELECT COUNT(*)
FROM healthcare_clean;

SELECT
    Name,
    Age,
    Gender,
    `Blood Type`,
    `Medical Condition`,
    `Date of Admission`,
    Doctor,
    Hospital,
    `Insurance Provider`,
    `Billing Amount`,
    `Room Number`,
    `Admission Type`,
    `Discharge Date`,
    Medication,
    `Test Results`,
    COUNT(*) AS Duplicate_Count
FROM healthcare_clean
GROUP BY
    Name,
    Age,
    Gender,
    `Blood Type`,
    `Medical Condition`,
    `Date of Admission`,
    Doctor,
    Hospital,
    `Insurance Provider`,
    `Billing Amount`,
    `Room Number`,
    `Admission Type`,
    `Discharge Date`,
    Medication,
    `Test Results`
HAVING COUNT(*) > 1;

SELECT *,
ROW_NUMBER() OVER(
PARTITION BY
    Name,
    Age,
    Gender,
    `Blood Type`,
    `Medical Condition`,
    `Date of Admission`,
    Doctor,
    Hospital,
    `Insurance Provider`,
    `Billing Amount`,
    `Room Number`,
    `Admission Type`,
    `Discharge Date`,
    Medication,
    `Test Results`
ORDER BY Name
) AS row_num
FROM healthcare_clean;


CREATE TABLE healthcare_clean2 AS
SELECT *
FROM
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY
    Name,
    Age,
    Gender,
    `Blood Type`,
    `Medical Condition`,
    `Date of Admission`,
    Doctor,
    Hospital,
    `Insurance Provider`,
    `Billing Amount`,
    `Room Number`,
    `Admission Type`,
    `Discharge Date`,
    Medication,
    `Test Results`
ORDER BY Name
) AS row_num
FROM healthcare_clean
) duplicates
WHERE row_num = 1;


ALTER TABLE healthcare_clean2
DROP COLUMN row_num;


SELECT COUNT(*)
FROM healthcare_clean2;


-- standerdizing data --

-- Name --

SELECT DISTINCT Name
FROM healthcare_clean2
ORDER BY Name;

UPDATE healthcare_clean2
SET Name = TRIM(Name);

UPDATE healthcare_clean2
SET Name = UPPER(Name);

-- Doctors --

SELECT DISTINCT Doctor
FROM healthcare_clean2
ORDER BY Doctor;

UPDATE healthcare_clean2
SET Doctor = TRIM(Doctor);

UPDATE healthcare_clean2
SET Doctor = UPPER(Doctor);

-- Hospital --

SELECT DISTINCT Hospital
FROM healthcare_clean2
ORDER BY Hospital;

UPDATE healthcare_clean2
SET Hospital = TRIM(Hospital);

UPDATE healthcare_clean2
SET Hospital = UPPER(Hospital);

-- Gender --

SELECT DISTINCT Gender
FROM healthcare_clean2;

UPDATE healthcare_clean2
SET Gender = TRIM(Gender);


UPDATE healthcare_clean2
SET Gender = 'Male'
WHERE UPPER(Gender) = 'MALE';
UPDATE healthcare_clean2

SET Gender = 'Female'
WHERE UPPER(Gender) = 'FEMALE';


-- Blood type --

SELECT DISTINCT `Blood Type`
FROM healthcare_clean2;

UPDATE healthcare_clean2
SET `Blood Type` = TRIM(`Blood Type`);


-- Medical condition --

SELECT DISTINCT `Medical Condition`
FROM healthcare_clean2
ORDER BY `Medical Condition`;

UPDATE healthcare_clean2
SET `Medical Condition` = TRIM(`Medical Condition`);


-- Insurance --

SELECT DISTINCT `Insurance Provider`
FROM healthcare_clean2
ORDER BY `Insurance Provider`;

UPDATE healthcare_clean2
SET `Insurance Provider` = TRIM(`Insurance Provider`);


-- Medication --

SELECT DISTINCT Medication
FROM healthcare_clean2
ORDER BY Medication;

UPDATE healthcare_clean2
SET Medication = TRIM(Medication);


-- Date --

SELECT
MIN(`Date of Admission`),
MAX(`Date of Admission`),
MIN(`Discharge Date`),
MAX(`Discharge Date`)
FROM healthcare_clean2;

ALTER TABLE healthcare_clean2
MODIFY `Date of Admission` DATE;

ALTER TABLE healthcare_clean2
MODIFY `Discharge Date` DATE;


-- Null and Blanks --


-- Nulls --

SELECT
SUM(Name IS NULL) AS Name_Nulls,
SUM(Age IS NULL) AS Age_Nulls,
SUM(Gender IS NULL) AS Gender_Nulls,
SUM(`Blood Type` IS NULL) AS BloodType_Nulls,
SUM(`Medical Condition` IS NULL) AS Condition_Nulls,
SUM(Doctor IS NULL) AS Doctor_Nulls,
SUM(Hospital IS NULL) AS Hospital_Nulls,
SUM(`Insurance Provider` IS NULL) AS Insurance_Nulls,
SUM(Medication IS NULL) AS Medication_Nulls,
SUM(`Billing Amount` IS NULL) AS Billing_Nulls
FROM healthcare_clean2;

-- Blanks --

SELECT *
FROM healthcare_clean2
WHERE
TRIM(Name) = ''
OR TRIM(Doctor) = ''
OR TRIM(Hospital) = ''
OR TRIM(Medication) = ''
OR TRIM(`Insurance Provider`) = ''
OR TRIM(`Medical Condition`) = '';

-- Blanks to Nulls --

UPDATE healthcare_clean2
SET
Name = NULLIF(TRIM(Name),''),
Doctor = NULLIF(TRIM(Doctor),''),
Hospital = NULLIF(TRIM(Hospital),''),
Medication = NULLIF(TRIM(Medication),''),
`Insurance Provider` = NULLIF(TRIM(`Insurance Provider`),''),
`Medical Condition` = NULLIF(TRIM(`Medical Condition`),'');

DELETE
FROM healthcare_clean2
WHERE
Name IS NULL
OR Age IS NULL
OR Gender IS NULL
OR `Medical Condition` IS NULL;

SELECT *
FROM healthcare_clean2
WHERE
Name IS NULL
OR Age IS NULL
OR Gender IS NULL
OR `Medical Condition` IS NULL;

-- Removing unnecessary columns or rows --

SELECT COUNT(*)
FROM healthcare_clean2;

SHOW COLUMNS
FROM healthcare_clean2;

SELECT *
FROM healthcare_clean2;

-- Billing amount range --

SELECT
MIN(`Billing Amount`) AS Minimum_Bill,
MAX(`Billing Amount`) AS Maximum_Bill
FROM healthcare_clean2;



SELECT *
FROM healthcare_clean2;







