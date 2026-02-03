-- data cleaning
show databases;
use world_layoffs;
show tables;
select * from layoffs;
-- 1. remove duplicates
-- 2. standardize
-- 3. null values or blank values
-- 4. remove irrelevant columns
create table layoffs_staging like layoffs;

insert layoffs_staging  select * from layoffs;
select * from  layoffs_staging  ;
select *,row_number() over(partition by company ,
location ,
industry , 
total_laid_off , 
percentage_laid_off ,
`date `,
stage ,
country ,
funds_raised_millions) as row_num from layoffs_staging  ;


create table layoffs_staging_2 
(company text ,
location text ,
industry text ,
total_laid_off int, 
percentage_laid_off text, 
date text ,
stage text ,
country text, 
funds_raised_millions int,
row_num int);

insert  layoffs_staging_2  (select *,row_number() over(partition by company ,
location ,
industry , 
total_laid_off , 
percentage_laid_off ,
'date ',
stage ,
country ,
funds_raised_millions) as row_num from layoffs_staging );
select * from layoffs_staging_2 ;

select * from layoffs_staging_2  where row_num>1;
SET SQL_SAFE_UPDATES = 0;
delete from layoffs_staging_2  where row_num>1;
select * from layoffs_staging_2  where row_num>1;


select * from layoffs_staging_2  ;

SET SQL_SAFE_UPDATES = 1;

-- deduplication success!!!
 -- standardizing the data
 
select company,trim(company) from layoffs_staging_2;

update layoffs_staging_2 set company= trim(company);

select distinct industry  from layoffs_staging_2 order by industry asc;
SET SQL_SAFE_UPDATES = 0;
update layoffs_staging_2 
set industry='Crypto' 
where industry like 'Crypto%';

select distinct location from layoffs_staging_2 
order by 1;


select distinct country from layoffs_staging_2 
order by 1;

select * from layoffs_staging_2 where country
 like 'United States%' order by 1;
 
 select distinct country
 , trim(trailing '.' from country) from layoffs_staging_2 
order by 1;

SET SQL_SAFE_UPDATES = 1;

update layoffs_staging_2
 set country = trim(trailing '.' from country) 
where country like 'United States%';

select `date`  from layoffs_staging_2 limit 5;
-- where 'date'=12/16/2022 ;
select * from layoffs_staging_2 limit 5;
select *  from layoffs_staging_2;
select `date`,
str_to_date(`date`,'%m/%d/%Y')
from layoffs_staging_2  ;

update layoffs_staging_2 
set `date`=str_to_date(`date`,'%m/%d/%Y') ;

alter table layoffs_staging_2 
modify column `date` date;

select * from   layoffs_staging_2 
where total_laid_off is null and percentage_laid_off  is null;


select * from  layoffs_staging_2  where industry
is null or industry='';
       
select * from  layoffs_staging_2  where 
company='Airbnb';

select * from  layoffs_staging_2  t1 join  layoffs_staging_2 t2
on t1.company=t2.company and t1.location=t2.location
where (t1.industry is null or t1.industry='')
 and t2.industry is not null; 


update layoffs_staging_2
set industry = null where industry='';

update  layoffs_staging_2 t1 join  layoffs_staging_2  t2 
on  t1.company=t2.company set t1.industry=t2.industry
where t1.industry is null 
 and t2.industry is not null; 
 
 select * from  layoffs_staging_2  where 
company like 'Bally%';

select * from layoffs_staging_2 ;

select * from   layoffs_staging_2 
where total_laid_off is null and percentage_laid_off  is null;

delete from   layoffs_staging_2 
where total_laid_off is null and percentage_laid_off  is null;

alter table  layoffs_staging_2
drop column row_num;







