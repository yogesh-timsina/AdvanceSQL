-- Store Procedure 
-- 1. Write a Query
-- Find the total Number of Customers from each country
use indexing_db

select column_name from information_schema.`COLUMNS` 
where table_name='customers';
select * from customers c ;
-- normal query
select 
Country,count(*) TotalCustomers
from customers
group by Country ;
-- where Country='nepal'

-- 2. Turning Query into a stored Procedure

USE indexing_db;

-- without parameter

create procedure GetCountryCustomer()
BEGIN 
select 
Country,count(*) TotalCustomers
from customers
group by Country ;
end

Call GetCountryCustomer;



--- with parameter
Create procedure GetCustomersByCity(IN p_city VARCHAR(100))
begin
    select *
    from customers
    where City = p_city;
END

CALL GetCustomersByCity('North Ruben');


CREATE PROCEDURE GetCountryWithParameter(IN p_country VARCHAR(100))
BEGIN 
    SELECT Country, COUNT(*) AS totalCustomer
    FROM customers c 
    WHERE c.Country = p_country
    GROUP BY Country;
END 


call GetCountryWithParameter('India') 

-- 3. Creating procedure wih multiple parameters

create procedure GetCustomerByCountry(
IN P_country VARCHAR(100),
in P_name varchar(100)
)
BEGIN 
	select * from customers c 
	where Country=P_country and c.FirstName =P_name;
END

Call GetCustomerByCountry('Mexico','Faith'); 

-- creating table for perform other activity
CREATE TABLE employees (
    id     INT AUTO_INCREMENT PRIMARY KEY,
    name   VARCHAR(100),
    salary DECIMAL(10,2)
);

INSERT INTO employees (name, salary) VALUES
    ('Alice', 60000),
    ('Bob',   40000),
    ('Carol', 25000);


-- 4. variables and if else
Create PROCEDURE  salary_level (In p_id int)
BEGIN 
	declare v_salary decimal(10,2);
select salary into v_salary
from employees where id=p_id;

if v_salary IS NULL THEN
select 'No employees or Salary found' as level;

elseif v_salary >= 50000 THEN 
select 'High' as level;

elseif v_salary>=30000 Then
select 'Medium' as level;

else 
select 'low' as level;
End if;

end 

call salary_level(3);
