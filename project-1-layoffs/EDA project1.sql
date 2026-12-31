-- EDA --

select*
from layoffs_staging2;

-- Earliest and latest layoffs --

SELECT
MIN(`date`) AS earliest_date,
MAX(`date`) AS latest_date
FROM layoffs_staging2;

-- Number of layoffs per year --

SELECT
YEAR(`date`) AS year,
COUNT(*) AS layoffs_events
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY year;

-- Layoffs per month --

SELECT
DATE_FORMAT(`date`,'%Y-%m') AS month,
COUNT(*) AS layoffs_events
FROM layoffs_staging2
GROUP BY month
ORDER BY month;

-- Largest single layoff --

SELECT *
FROM layoffs_staging2
ORDER BY total_laid_off DESC;

-- Top 20 largest layoffs --

SELECT company,
total_laid_off,
`date`
FROM layoffs_staging2
ORDER BY total_laid_off DESC
LIMIT 20;

-- Companies with the most layoffs --

SELECT
company,
SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY company
ORDER BY total_layoffs DESC;

-- Number of layoff events per company --

SELECT
company,
COUNT(*) AS layoffs_events
FROM layoffs_staging2
GROUP BY company
ORDER BY layoffs_events DESC;

-- Total layoffs by industry --

SELECT
industry,
SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY industry
ORDER BY total_layoffs DESC;

-- Number of companies in each industry --

SELECT
industry,
COUNT(DISTINCT company) AS companies
FROM layoffs_staging2
GROUP BY industry
ORDER BY companies DESC;

-- Total layoffs by country --

SELECT
country,
SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY country
ORDER BY total_layoffs DESC;

-- Number of layoff events by country --

SELECT
country,
COUNT(*) AS layoffs_events
FROM layoffs_staging2
GROUP BY country
ORDER BY layoffs_events DESC;

-- Layoffs by funding stage --

SELECT
stage,
SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY stage
ORDER BY total_layoffs DESC;

-- Average layoffs by stage --

SELECT
stage,
AVG(total_laid_off) AS avg_layoffs
FROM layoffs_staging2
GROUP BY stage
ORDER BY avg_layoffs DESC;

-- Companies with the most funding --

SELECT
company,
funds_raised_millions
FROM layoffs_staging2
ORDER BY funds_raised_millions DESC;

-- Average funding by industry --

SELECT
industry,
AVG(funds_raised_millions) AS avg_funding
FROM layoffs_staging2
GROUP BY industry
ORDER BY avg_funding DESC;

-- Companies that Shut Down --

SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1;

-- Companies with 100% layoffs --

SELECT
company,
SUM(total_laid_off)
FROM layoffs_staging2
WHERE percentage_laid_off = 1
GROUP BY company
ORDER BY SUM(total_laid_off) DESC;

-- Total layoffs by year --

SELECT
YEAR(`date`) AS year,
SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY year;

-- Top companies each year --

SELECT
YEAR(`date`) AS year,
company,
SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY YEAR(`date`), company
ORDER BY year, total_layoffs DESC;

-- Monthly layoffs --

SELECT
DATE_FORMAT(`date`,'%Y-%m') AS month,
SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY month
ORDER BY month;

-- Rolling total layoffs --

WITH monthly_totals AS
(
SELECT
DATE_FORMAT(`date`,'%Y-%m') AS month,
SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY month
)
SELECT *,
SUM(total_layoffs) OVER(ORDER BY month) AS rolling_total
FROM monthly_totals;

-- Top Companies by Year (Ranking) --

WITH company_year AS
(
SELECT
company,
YEAR(`date`) AS year,
SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY company,YEAR(`date`)
),

company_rank AS
(
SELECT *,
DENSE_RANK() OVER(
PARTITION BY year
ORDER BY total_laid_off DESC
) AS ranking
FROM company_year
)
SELECT *
FROM company_rank
WHERE ranking <= 5;

-- Distribution of Layoffs --

SELECT
CASE
WHEN total_laid_off < 100 THEN '0-99'
WHEN total_laid_off < 500 THEN '100-499'
WHEN total_laid_off < 1000 THEN '500-999'
WHEN total_laid_off < 5000 THEN '1000-4999'
ELSE '5000+'
END AS layoff_group,
COUNT(*) AS companies
FROM layoffs_staging2
GROUP BY layoff_group
ORDER BY companies DESC;












