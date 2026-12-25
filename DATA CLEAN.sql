-- data cleaning
Select * from layoffs;
-- 1 data cleaning
-- 2 standardization
-- 3 null and blank values
-- 4 remove any coloumn

create table layoffs_staging like layoffs; /* dummy stage so gonna change a lot so insread of original we creat a same another to work on*/
select * from layoffs_staging;
insert  layoffs_staging
select * 
from layoffs;


select * from layoffs_staging;


Select *,
row_number() over(partition by 
company,location,industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions) as row_num
from layoffs_staging;

with duplicate_cte as(  /*removing dupliactes as 2 and greater maybe repeated)*/
Select *,
row_number() over(partition by 
company,location,industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions) as row_num
from layoffs_staging
)
Select * from duplicate_cte 
where row_num>1;


CREATE TABLE `layoffs_staging2` (    /*layoff stge2 created for treating duplicates*/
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

select * 
from layoffs_staging2;

insert into layoffs_staging2
Select *,
row_number() over(partition by 
company,location,industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions) as row_num
from layoffs_staging;

SET SQL_SAFE_UPDATES=0;

Delete  
from layoffs_staging2
where row_num>1;

Select * from layoffs_staging2 where row_num>1;

SET SQL_SAFE_UPDATES=1;

Select * from layoffs_staging2;


-- STANDARDISING THE DATA

Select company,trim(company)
from layoffs_staging2;

update layoffs_staging2
set company=trim(company);

Select company from layoffs_staging2;


Select * from layoffs_staging2;

Select distinct(industry) from layoffs_staging2;   -- INDUSTRY

Select * from layoffs_staging2 where industry like 'crypto%';

update layoffs_staging2
set industry ='Crypto' where industry like 'crypto%'; /* whererver it was crypto currency it was all standardized to crypto*/

Select * from layoffs_staging2 where industry like 'Crypto%';

Select distinct(country) from layoffs_staging2 order by 1;/* we can do coiuntry(.) clear by trim and trailing too Set country=trim(trailing'.'from country*/

Select * from layoffs_staging2 where country like 'United State%';

update layoffs_staging2
set country='United States' where country like 'United State%';

Select `date` from layoffs_staging2; -- converting date to real date thing for timeseries and EDA

Select `date` , 
str_to_date(`date`,'%m/%d/%Y')
from layoffs_staging2;

Update layoffs_staging2
set `date`= str_to_date(`date`,'%m/%d/%Y');

Select `date` 
from layoffs_staging2;

Alter table layoffs_staging2
modify column `date` date;

-- HANDLING NULL VALUES
Select * from layoffs_staging2 
where total_laid_off is null; 

Select * from layoffs_staging2 where (industry is null or industry ='');

Select * from layoffs_staging2 where company='Airbnb';

update layoffs_staging2
set industry = NULL
where industry='';

Select t1.industry,t2.industry from layoffs_staging2 t1 
JOIN layoffs_staging2 t2
	ON t1.company=t2.company
where t1.industry is null 
AND t2.industry is not null;

update layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company=t2.company
SET t1.industry=t2.industry
where t1.industry is null 
AND t2.industry is not null;

Select industry from layoffs_staging2;

Select * from layoffs_staging2 where (industry is null or industry ='');

Select * from layoffs_staging2 where company="Bally's Interactive";

Select company,stage from layoffs_staging2; -- stages column cleaning

Select company from layoffs_staging2 where stage='unknown';

Select * from layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company=t2.company
where t1.company='Unknown'
AND t2.company is not null;

-- laid of section
Select * from layoffs_staging2 
where total_laid_off is null 
AND percentage_laid_off is null;

-- rows with both null total and percentage is removed
Delete 
from layoffs_staging2 
where total_laid_off is null 
AND percentage_laid_off is null; 

Alter table layoffs_staging2
drop column row_num;

Select * from layoffs_staging2 ;


-- EXPLORATORY DATA ANALYSIS





