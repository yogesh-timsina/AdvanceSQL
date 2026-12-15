create Database Industry_financials_analysis;
use Industry_financials_analysis;

-- Creating table for industry_financials_analysis

create table Industry_financials(
Year INTEGER,
Industry_aggregation_NZSIOC VARCHAR(100),
Industry_code_NZSIOC INTEGER(20),
Industry_name_NZSIOC VARCHAR(50),
Units VARCHAR(50),
Variable_code VARCHAR(50),
variable_name varchar(50),
variable_category VARCHAR(50),
value INTEGER (50),
Industry_code_ANZSICO6 VARCHAR(50)
);
SELECT column_name from information_schema.columns
where table_name='Industry_financials';

insert into Industry_financials 
select * from `industry_records.csv`;

-- Error occur at insertion because of incorrect datatype and size
-- Altering each column if datatype and size provide error 

alter table Industry_financials 
modify Industry_code_ANZSICO6 VARCHAR(150);

alter table Industry_financials 
modify variable_name varchar(100);

alter table Industry_financials 
modify Industry_code_NZSIOC varchar(50);

alter table Industry_financials 
modify Industry_name_NZSIOC VARCHAR(100);

alter table Industry_financials 
modify value varchar (50);

-- after fixing error inserting data into industry_financials table

insert into Industry_financials 
select * from `industry_records.csv` ;

-- showing details of the table industry_financials

select column_name,DATA_TYPE from information_schema.COLUMNS
where table_name='Industry_financials';

CREATE INDEX year_idx
ON Industry_financials (Year);

drop index year_idx on Industry_financials;

create index ids_code_idx
on Industry_financials(Industry_code_NZSIOC);

-- select 
select * from Industry_financials;

select * from Industry_financials
where  variable_category='Financial ratios';
-- 400 row(s) fetched - 0.006s (0.001s fetch), on 2026-12-14 at 15:37:29
create index VarCat
on Industry_financials(variable_category);

select * from Industry_financials
where variable_category='Financial ratios';
-- 200 row(s) fetched - 0.007s, on 2026-12-14 at 15:44:26

drop index ids_code_idx on Industry_financials;

select * from Industry_financials
where Industry_code_NZSIOC='AA32';

-- 400 row(s) fetched - 0.083s (0.001s fetch), on 2026-12-14 at 15:50:23

create index idx_ind_code
on Industry_financials (Industry_code_NZSIOC);

select * from Industry_financials
where Industry_code_NZSIOC='AA32';

-- 200 row(s) fetched - 0.004s (0.001s fetch), on 2026-12-14 at 15:52:36
-- Composite Index

select * from Industry_financials
where variable_code='H10' and value='9483';
-- 1 row(s) fetched - 0.077s, on 2026-12-14 at 15:56:29

create index idx_code_value
on Industry_financials(variable_code,value);

select * from Industry_financials
where variable_code='H10' and value='9483';
-- 1 row(s) fetched - 0.037s, on 2026-12-14 at 15:57:49