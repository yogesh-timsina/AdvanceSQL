create database indexing_db;
use indexing_db;

CREATE TABLE customers (
    `Index` INT PRIMARY KEY,
    `Customer Id` VARCHAR(50),
    `First Name` VARCHAR(100),
    `Last Name` VARCHAR(100),
    `Company` VARCHAR(150),
    `City` VARCHAR(100),
    `Country` VARCHAR(100),
    `Phone 1` VARCHAR(50),
    `Phone 2` VARCHAR(50),
    `Email` VARCHAR(150),
    `Subscription Date` DATE,
    `Website` VARCHAR(255)
);
-- importing Customers.csv file as Customers table into indexing_db
 
-- before indexing

select * from customers c ;
-- output time 
-- 196423 row(s) fetched - 0.83s (0.387s fetch), on 2026-12-15 at 17:31:56

select customerid
from customers;
-- output time 
-- 196423 row(s) fetched - 0.36s (0.024s fetch), on 2026-12-15 at 17:40:05

select concat(Firstname,' ',LastName) as FullName
from customers;
-- output time
-- 196423 row(s) fetched - 0.317s (0.027s fetch), on 2026-12-15 at 17:43:21

Create index idx_fullname
on customers(FirstName,LastName);

Create Index idx_customer_id
on customers (customerid);

-- After Creating Index
select customerid
from customers;
-- output time
-- 196423 row(s) fetched - 0.346s (0.032s fetch), on 2026-12-15 at 17:50:27

select concat(Firstname,' ',LastName) as FullName
from customers;
-- output time
-- 196423 row(s) fetched - 0.301s (0.021s fetch), on 2026-12-15 at 17:52:05


