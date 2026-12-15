use Employees_analysis;
select * from employees;

-- Qn. Find the employees who's salary is more than the average salary 
--     earned by all employee

/*
 sql query 
 select avg(salary) from employees; 
 
 select * from employees
 where salary> result of first query
 
 */
-- creating 2 dummy table for performing this query and if in case
CREATE TABLE departments (
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location  VARCHAR(50)
);

CREATE TABLE employees2 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary   INT,
    dept_id  INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments (dept_id, dept_name, location) VALUES
(1,  'HR',         'Kathmandu'),
(2,  'IT',         'Lalitpur'),
(3,  'Finance',    'Bhaktapur'),
(4,  'Marketing',  'Pokhara'),
(5,  'Sales',      'Biratnagar'),
(6,  'Operations', 'Butwal'),
(7,  'Legal',      'Kathmandu'),
(8,  'Support',    'Lalitpur'),
(9,  'Research',   'Pokhara'),
(10, 'Admin',      'Kathmandu');

INSERT INTO employees2 (emp_id, emp_name, salary, dept_id) VALUES
(101, 'Ram',     45000, 1),
(102, 'Sita',    80000, 2),
(103, 'Hari',    65000, 3),
(104, 'Gita',    55000, 4),
(105, 'Shyam',   70000, 2),
(106, 'Mina',    40000, 5),
(107, 'Bikash',  90000, 2),
(108, 'Anita',   52000, 3),
(109, 'Suman',   48000, 1),
(110, 'Prakash', 75000, 6);


-- Basic Sub query 
-- subquery in where(employee earning more than avg salary)
select emp_name, salary 
from employees2 e 
where e.salary >(
select avg(salary) from employees2
);

-- subquery Using In
select emp_name,dept_id
from employees2 e 
where dept_id IN(
select d.dept_id from departments d 
where d.location ='Kathmandu'
);
-- Highest salary
select emp_name,salary
from employees2 e 
where salary=(select Max(salary) from employees2)

-- Using NOT IN (department having no emp)
select dept_name
from departments d 
where dept_id not In (select dept_id from employees2 e )

-- Using EXISTS 
select d.dept_name
from departments d 
where EXISTS (select 1 from employees2 e
where e.dept_id =d.dept_id );

-- subquery in select (each emp depart)
select e.emp_name,(
select d.dept_name
from departments d 
where d.dept_id =e.dept_id) as department
from employees2 e;


-- sub query in From (department whose avg sal>50000)
select dept_id, avg_sal
from (select dept_id, avg(salary) as avg_sal
from employees2 e 
group by dept_id) as dept_avg
where avg_sal>50000;
-- SubQuery
 select * from Employees_analysis.employees-- outer or main query
 where salary>(
 select avg(salary) from Employees_analysis.employees -- subquery or inner quey
 );




/*TYPES OF SUBQUERY
 * 1.Scalar Subquery
 * 2.Multiple Row Subquery
 * 3.Correlated Subquery
 * */

-- 1.Scalary Subquery=it always returns one row and one column
select * from Employees_analysis.employees-- outer or main query
where salary>(
select avg(salary) from Employees_analysis.employees -- subquery or inner quey
);
-- scalar subquery on Join
select *
from employees
join (select avg(salary) sal from employees) as avg_salary
on employees.salary>avg_salary.sal;

-- 2.Multiple Row Subquery= it returns multiple column and multiple row
--   and returns only 1 column and multiple rows.
-- QN. find the employees who earn the highest salary in each department.

select Team,max(salary)
from employees
group by Team;

select * from employees
where (Team,salary) in (select Team,max(salary)
from employees
group by Team
);

-- Single column, multiple row subquery

select  * from departments d -- multi row
where d.dept_id not in (select distinct e.dept_id from employees2 e );--  one column

-- 3. Correlated sUbquery= sub query is related with outer query (value depend upon outer query)
-- QN. Find the employees in each department who earn more than the average salary in that department.

select * from 
employees2 e1
where salary>(
select avg(salary)
from employees2 e2
where e2.dept_id =e1.dept_id
)

-- on our old tables
select * from employees e 
where e.Salary >(
select avg(salary)
from employees e1
where e1.team=e.Team
)

-- Qn. Find departmet who do not have any employees
select * from departments d 
where not exists (select 1 from employees2 e where e.dept_id= d.dept_id );

--       Nested Subquery     
CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    store_id INT NOT NULL,
    store_name VARCHAR(100) NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

INSERT INTO sales (store_id, store_name, product_name, quantity, price) VALUES
(101, 'Kathmandu Central', 'Wireless Mouse', 5, 1200.00),
(101, 'Kathmandu Central', 'Mechanical Keyboard', 2, 4500.00),
(102, 'Lalitpur Hub', 'USB-C Hub', 8, 2200.00),
(102, 'Lalitpur Hub', 'Laptop Stand', 4, 1800.00),
(103, 'Pokhara Mart', 'Gaming Headset', 3, 3500.00),
(103, 'Pokhara Mart', 'Webcam HD', 6, 2800.00),
(101, 'Kathmandu Central', 'Monitor 24-inch', 2, 18500.00),
(104, 'Bhaktapur Store', 'External SSD 1TB', 4, 11000.00),
(104, 'Bhaktapur Store', 'HDMI Cable', 15, 450.00),
(102, 'Lalitpur Hub', 'Wireless Mouse', 7, 1200.00),
(105, 'Biratnagar Outlet', 'Bluetooth Speaker', 5, 3200.00),
(105, 'Biratnagar Outlet', 'Power Bank 20000mAh', 9, 2500.00),
(101, 'Kathmandu Central', 'Laptop Backpack', 6, 2400.00),
(103, 'Pokhara Mart', 'Mechanical Keyboard', 3, 4500.00),
(104, 'Bhaktapur Store', 'USB Flash Drive 64GB', 12, 950.00),
(102, 'Lalitpur Hub', 'Monitor 24-inch', 1, 18500.00),
(105, 'Biratnagar Outlet', 'Wireless Earbuds', 8, 2900.00),
(101, 'Kathmandu Central', 'Desk Mat', 10, 800.00),
(103, 'Pokhara Mart', 'Laptop Stand', 5, 1800.00),
(104, 'Bhaktapur Store', 'Gaming Headset', 2, 3500.00);

-- find stores who's sales where better than the average sales accross all the stores
-- with clause-> used to remove multiple same query writing process
with sales AS 
(select store_name,sum(price) as total_sales
from sales
group by store_name)
select * from sales
join (select avg(total_sales) as sales from sales x) avg_sales
on sales.total_sales>avg_sales.sales;

-- Subquery in Clasue
-- 1.Select
-- QN. fetch all employee details and add remarks to those employees who earn more than 
--     the average pay
select *, 
(case when salary> (select avg(salary) from employees2) then "Higher than average" else "Lower than average" end) 
as remarks
from employees2 e; -- not a good way

select *,
(case when salary>avg_sal.sal
then 'Higher than average'
else 'Lower than average'
end) as remarks
from employees2
cross join (select avg(salary) sal from employees2) avg_sal;

-- 2. Having
-- QN. find the stores who have sold more units than the average units sold by all stores.
 select store_name, sum(quantity)
 from sales
 group by sales.store_name
 having sum(quantity)>(select avg(quantity) from sales);
 

