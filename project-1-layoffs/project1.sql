select*
from layoffs;

create table layoffs_staging
like layoffs;

select*
from layoffs_staging;

insert layoffs_staging
select*
from layoffs;

-- removing duplicates --

select*,
row_number()  over(
partition by company, industry, total_laid_off, percentage_laid_off, `date`) as row_num
from layoffs_staging;

with duplicate_cte as
(
select*,
row_number()  over(
partition by company,location, industry, total_laid_off, percentage_laid_off, `date`,stage, country, funds_raised_millions) as row_num
from layoffs_staging
)
select*
from duplicate_cte 
where row_num > 1;

select*
from layoffs_staging
where company = 'casper';

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


select*
from layoffs_staging2;

insert into layoffs_staging2
select*,
row_number()  over(
partition by company,location, industry, total_laid_off, percentage_laid_off, `date`,stage, country, funds_raised_millions) as row_num
from layoffs_staging;

delete
from layoffs_staging2
where row_num > 1;



-- standardizing data --

select*
from layoffs_staging2;

select company , trim(company)
from layoffs_staging2;

update layoffs_staging2
set company = trim(company);

-- industry --

select *
from layoffs_staging2
where industry like 'crypto%';

update layoffs_staging2
set industry = 'Crypto'
where industry like 'crypto%';

select distinct industry
from layoffs_staging2;

-- country --

select distinct country
from layoffs_staging2
where country like '%united states%';

update layoffs_staging2
set country = 'United states' 
where country like '%united states%';

-- date --

select `date`
from layoffs_staging2;

update layoffs_staging2
set `date` = str_to_date(`date`, '%m/%d/%Y');

alter table layoffs_staging2
modify column `date` date;

-- null and blanks --

select*
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;


select*
from layoffs_staging2
where industry is null
or industry = '';

select*
from layoffs_staging2
where company = 'Airbnb';

select*
from layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
where (t1.industry is null or t1.industry = '')
and t2.industry is not null;


update layoffs_staging2 
set industry = null
where industry = '';


update layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
set t1.industry = t2.industry
where t1.industry is null 
and t2.industry is not null;

select*
from layoffs_staging2
where company like 'bally%';

-- removing null rows --

DELETE
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

select*
from layoffs_staging2;


ALTER TABLE layoffs_staging2
DROP COLUMN row_num;


















