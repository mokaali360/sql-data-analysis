-- EDA --

SELECT *
FROM healthcare_clean2;

-- Age analysis

-- Youngest and oldest patients --

SELECT
MIN(Age) AS Youngest,
MAX(Age) AS Oldest
FROM healthcare_clean2;

-- Average age --

SELECT
ROUND(AVG(Age),2) Average_Age
FROM healthcare_clean2;

-- Age Distribution --

SELECT Age,
COUNT(*) Number_of_Patients
FROM healthcare_clean2
GROUP BY Age
ORDER BY Age;

-- Age Groups --

SELECT
CASE
WHEN Age <20 THEN 'Under 20'
WHEN Age BETWEEN 20 AND 39 THEN '20-39'
WHEN Age BETWEEN 40 AND 59 THEN '40-59'
WHEN Age BETWEEN 60 AND 79 THEN '60-79'
ELSE '80+'
END Age_Group,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY Age_Group
ORDER BY Age_Group;


-- Gender Analysis --

SELECT Gender,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY Gender;

-- Percentage of each gender --

SELECT
Gender,
COUNT(*) Patients,
ROUND(COUNT(*)*100/(SELECT COUNT(*) FROM healthcare_clean2),2) Percentage
FROM healthcare_clean2
GROUP BY Gender;


-- Blood Type Analysis --

SELECT
`Blood Type`,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY `Blood Type`
ORDER BY Patients DESC;


-- Medical Condition Analysis --

-- Most common conditions --

SELECT
`Medical Condition`,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY `Medical Condition`
ORDER BY Patients DESC;

-- Percentage --

SELECT
`Medical Condition`,
COUNT(*) Patients,
ROUND(COUNT(*)*100/(SELECT COUNT(*) FROM healthcare_clean2),2) Percentage
FROM healthcare_clean2
GROUP BY `Medical Condition`
ORDER BY Patients DESC;



-- Billing Analysis --

-- Summary Statistics --

SELECT
MIN(`Billing Amount`) Minimum_Bill,
MAX(`Billing Amount`) Maximum_Bill,
ROUND(AVG(`Billing Amount`),2) Average_Bill,
ROUND(STDDEV(`Billing Amount`),2) Std_Dev
FROM healthcare_clean2;

-- Highest Bills --

SELECT
Name,
`Medical Condition`,
`Billing Amount`
FROM healthcare_clean2
ORDER BY `Billing Amount` DESC
LIMIT 10;

-- Lowest Bills --

SELECT
Name,
`Billing Amount`
FROM healthcare_clean2
ORDER BY `Billing Amount`
LIMIT 10;



-- Admission Type Analysis --

SELECT
`Admission Type`,
COUNT(*) Admissions
FROM healthcare_clean2
GROUP BY `Admission Type`
ORDER BY Admissions DESC;



-- Insurance Provider Analysis --

SELECT
`Insurance Provider`,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY `Insurance Provider`
ORDER BY Patients DESC;

-- Average Bill by Insurance --

SELECT
`Insurance Provider`,
ROUND(AVG(`Billing Amount`),2) Average_Bill
FROM healthcare_clean2
GROUP BY `Insurance Provider`
ORDER BY Average_Bill DESC;

-- Medication Analysis --

-- Most prescribed medications --

SELECT
Medication,
COUNT(*) Times_Prescribed
FROM healthcare_clean2
GROUP BY Medication
ORDER BY Times_Prescribed DESC;



-- Test Results Analysis --

SELECT
`Test Results`,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY `Test Results`
ORDER BY Patients DESC;



-- Hospital Analysis --

-- Number of patients per hospital --

SELECT
Hospital,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY Hospital
ORDER BY Patients DESC;

-- Average bill by hospital --

SELECT
Hospital,
ROUND(AVG(`Billing Amount`),2) Average_Bill
FROM healthcare_clean2
GROUP BY Hospital
ORDER BY Average_Bill DESC;



-- Doctor Analysis --

-- Patients per doctor --

SELECT
Doctor,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY Doctor
ORDER BY Patients DESC;

-- Highest average billing doctor --

SELECT
Doctor,
ROUND(AVG(`Billing Amount`),2) Average_Bill
FROM healthcare_clean2
GROUP BY Doctor
ORDER BY Average_Bill DESC;



-- Length of Stay Analysis --

-- Length of Stay --

SELECT
Name,
DATEDIFF(`Discharge Date`,`Date of Admission`) Length_of_Stay
FROM healthcare_clean2;

-- Average Stay --

SELECT
ROUND(AVG(DATEDIFF(`Discharge Date`,`Date of Admission`)),2) Average_Stay
FROM healthcare_clean2;

-- Longest Stay --

SELECT
Name,
Hospital,
DATEDIFF(`Discharge Date`,`Date of Admission`) Days
FROM healthcare_clean2
ORDER BY Days DESC
LIMIT 10;



-- Monthly Admissions --

SELECT
YEAR(`Date of Admission`) Year,
MONTH(`Date of Admission`) Month,
COUNT(*) Admissions
FROM healthcare_clean2
GROUP BY Year,Month
ORDER BY Year,Month;



-- Yearly Admissions --

SELECT
YEAR(`Date of Admission`) Year,
COUNT(*) Admissions
FROM healthcare_clean2
GROUP BY Year
ORDER BY Year;



-- Medical Condition by Gender --

SELECT
Gender,
`Medical Condition`,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY Gender,`Medical Condition`
ORDER BY Gender,Patients DESC;



-- Medical Condition by Age Group --

SELECT
CASE
WHEN Age<20 THEN 'Under 20'
WHEN Age BETWEEN 20 AND 39 THEN '20-39'
WHEN Age BETWEEN 40 AND 59 THEN '40-59'
WHEN Age BETWEEN 60 AND 79 THEN '60-79'
ELSE '80+'
END Age_Group,
`Medical Condition`,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY Age_Group,`Medical Condition`
ORDER BY Age_Group;



-- Billing by Medical Condition --

SELECT
`Medical Condition`,
ROUND(AVG(`Billing Amount`),2) Average_Bill,
MAX(`Billing Amount`) Highest_Bill,
MIN(`Billing Amount`) Lowest_Bill
FROM healthcare_clean2
GROUP BY `Medical Condition`
ORDER BY Average_Bill DESC;



-- Billing by Admission Type --

SELECT
`Admission Type`,
ROUND(AVG(`Billing Amount`),2) Average_Bill
FROM healthcare_clean2
GROUP BY `Admission Type`
ORDER BY Average_Bill DESC;



-- Blood Type vs Medical Condition --

SELECT
`Blood Type`,
`Medical Condition`,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY `Blood Type`,`Medical Condition`
ORDER BY `Blood Type`;



-- Test Results by Medical Condition --

SELECT
`Medical Condition`,
`Test Results`,
COUNT(*) Patients
FROM healthcare_clean2
GROUP BY `Medical Condition`,`Test Results`
ORDER BY `Medical Condition`;



-- Hospital Performance --

SELECT
Hospital,
COUNT(*) Patients,
ROUND(AVG(`Billing Amount`),2) Average_Bill,
ROUND(AVG(DATEDIFF(`Discharge Date`,`Date of Admission`)),2) Average_Stay
FROM healthcare_clean2
GROUP BY Hospital
ORDER BY Patients DESC;



-- Top 10 Most Expensive Patients --

SELECT
Name,
Hospital,
Doctor,
`Medical Condition`,
`Billing Amount`
FROM healthcare_clean2
ORDER BY `Billing Amount` DESC
LIMIT 10;



-- Top 10 Longest Hospital Stays --

SELECT
Name,
Hospital,
DATEDIFF(`Discharge Date`,`Date of Admission`) Days
FROM healthcare_clean2
ORDER BY Days DESC
LIMIT 10;



-- Statistical Summary --

SELECT
COUNT(*) Total_Patients,
ROUND(AVG(Age),2) Average_Age,
ROUND(AVG(`Billing Amount`),2) Average_Bill,
MIN(`Billing Amount`) Lowest_Bill,
MAX(`Billing Amount`) Highest_Bill,
ROUND(AVG(DATEDIFF(`Discharge Date`,`Date of Admission`)),2) Average_Length_of_Stay
FROM healthcare_clean2;








































