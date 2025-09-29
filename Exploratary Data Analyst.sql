-- Exploratary Data Analyst
select max(total_laid_off) As `Max` from layoffs_staging2;

select * from layoffs_staging2 
where percentage_laid_off=1
order by total_laid_off desc;

select company, sum(total_laid_off) -- sum here for get total sum of company from all rows
from layoffs_staging2
group by company -- The SUM is calculated for each group (each company).
order by 2 desc; -- 2 refers to the second column in the SELECT, which is SUM(total_laid_off).//Desc from bigger to smaller

select min(`date`),max(`date`) from layoffs_staging2;

select industry,sum(total_laid_off)
from layoffs_staging2
group by industry
order by 2 desc;

select `date`,sum(total_laid_off)
from layoffs_staging2
group by `date`
order by 1 desc;


select YEAR(`date`),sum(total_laid_off) -- year for extract year from date
from layoffs_staging2
group by YEAR(`date`)
order by 1 desc;

SELECT stage , sum(total_laid_off)
from layoffs_staging2
group by stage
order by 2 desc;

select substring(`date`,1,7) as `Month`,sum(total_laid_off) as total
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `Month`
order by 1 asc;

WITH Rolling_Total AS (
select substring(`date`,1,7) as `Month`,sum(total_laid_off) as total
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `Month`
order by 1 asc
)

select `Month`, total, sum(total) over(order by `Month`) as  total_rolling from Rolling_Total;

-- 
select company,sum(total_laid_off),Year(`date`)
from layoffs_staging2
group by company,`date`
order by 3 desc;

With company_year (company,laidOff,years) as(
select company,sum(total_laid_off),Year(`date`)
from layoffs_staging2
group by company,`date`
order by 3 desc
),Company_Year_Rank AS
(
select *,
dense_rank() Over(partition by years order by laidOff desc)  as ranking
from company_year 
where years is not null )

select *
from Company_Year_Rank where ranking<5;