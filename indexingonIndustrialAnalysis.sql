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

-- inserting data into industry_financials from CSV file (60000+ data)

select * from Industry_financials;
-- output time 
-- 60255 row(s) fetched - 0.211s (0.068s fetch), on 2026-12-16 at 10:27:50

-- INDEX CREATION
create index ids_code_idx
on Industry_financials(Industry_code_NZSIOC);

-- After INDEXING
select * from Industry_financials;
-- Output
-- 60255 row(s) fetched - 0.189s (0.062s fetch), on 2026-12-16 at 10:30:05

-- before indexing on column
select * from Industry_financials
where  variable_category='Financial ratios';
-- 12883 row(s) fetched - 0.085s (0.026s fetch), on 2026-12-16 at 10:30:58

-- Index on variable_category column
create index VarCat
on Industry_financials(variable_category);

-- after creating index
select * from Industry_financials
where variable_category='Financial ratios';
-- output 
-- 12883 row(s) fetched - 0.085s (0.021s fetch), on 2026-12-16 at 10:31:50

-- BEFORE INDEXING
select * from Industry_financials
where Industry_code_NZSIOC='AA32';
-- output 
-- 403 row(s) fetched - 0.008s (0.001s fetch), on 2026-12-16 at 10:33:38

-- INDEXING
create index idx_ind_code
on Industry_financials (Industry_code_NZSIOC);

-- After INDEXING
select * from Industry_financials
where Industry_code_NZSIOC='AA32';

-- 403 row(s) fetched - 0.006s, on 2026-12-16 at 10:34:28

-- BEFORE INDEXING
select * from Industry_financials
where variable_code='H10' and value='9483';
-- 1 row(s) fetched - 0.049s, on 2026-12-16 at 10:35:43

-- INDEXING
create index idx_vrCode
on Industry_financials(variable_code);

create index idx_value
on Industry_financials(value);

-- After
select * from Industry_financials
where variable_code='H10' and value='9483';

-- OUTPUT
-- 1 row(s) fetched - 0.003s, on 2026-12-16 at 10:38:50
