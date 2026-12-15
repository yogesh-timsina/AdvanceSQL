CREATE  database Employees_analysis;
use Employees_analysis;
-- importing employee.csv file as table employees 
-- table information
select column_name, data_type from information_schema.`COLUMNS` c 
where table_name='employees';
-- 11 row(s) fetched - 0.003s, on 2026-12-14 at 15:21:41

-- Create Index on employee table 
-- alter table employee
-- modify 'First Name' To 'FirstName'; 
create index first_name_idx
on employees(FirstName);

select * from employees;

drop index first_name_idx on employees;

select * from employees
where FirstName ='Thomas';
-- 7 row(s) fetched - 0.003s, on 2026-12-14 at 16:00:57

create index first_name_idx
on employees(FirstName);

select * from employees 
where FirstName ='Thomas';
-- 7 row(s) fetched - 0.002s, on 2026-12-14 at 16:02:43






 





