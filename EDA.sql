-- EXPLORATORY DATA ANALYSIS
-- well start with total_laid_off as percetnage isnt usefull as we dont know the total from which we can see what percentage is being deducted
Select * from layoffs_staging2;

Select max(total_laid_off),max(percentage_laid_off)
from layoffs_staging2;                           -- 1.one go 12000 people and max percentage is 1 which is 100% company laided off

Select * from layoffs_staging2
where percentage_laid_off=1
order by funds_raised_millions desc;             -- 2.Companies with 100% lay off and highest funding

Select company, sum(total_laid_off)              -- 3.Amazon laid of maximum
from layoffs_staging2 group by company
order by 2 desc;

Select `date`,sum(total_laid_off) from
layoffs_staging2 group by date order by date desc;

Select min(date),max(date) from  				-- 4.Near about covid started
layoffs_staging2;

Select industry, sum(total_laid_off)              -- 5.Consumer and retail hit hard
from layoffs_staging2 group by industry
order by 2 desc;

Select country, sum(total_laid_off)              -- 6.USA laid of maximum
from layoffs_staging2 group by country
order by 2 desc;

Select year(`date`), sum(total_laid_off)              -- 7. year 2022 laid of maximum but 2023 has lot of laid in 3 months
from layoffs_staging2 group by year(`date`)
order by 1 desc;

Select substring(`date`,1,7) as `Month`,Sum(total_laid_off)     
from layoffs_staging2 
where substring(`date`,1,7) is not null
group by `Month`
order by 1 asc;

with total as(
Select substring(`date`,1,7) as `Month`,Sum(total_laid_off) as total_off              -- 8 Rolling total
from layoffs_staging2 
where substring(`date`,1,7) is not null
group by `Month`
order by 1 asc
)
Select `month`,total_off,
sum(total_off) over(order by `month`) as rolling_total
from total;


Select company, year(`date`) as year,sum(total_laid_off) as total_laid
from layoffs_staging2 
group by company, year(`date`)
order by 3 desc; 



with company_year (company,years,total_laid_off) as(
Select company, year(`date`),sum(total_laid_off) 
from layoffs_staging2 
group by company, year(`date`)
),
 Company_year_rank as(
Select *, dense_rank() over(partition by years order by total_laid_off desc) as ranking
from company_year
where years is not null)
Select * 
from Company_year_rank
where ranking<=5;


Select * from layoffs_staging2;