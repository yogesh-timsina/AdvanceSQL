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
-- importing Customers.csv file as Customers table into indexing_db.customers
 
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



Create index idx_firstname
on customers(FirstName);

Create index idx_lastname
on customers(LastName);

Create Index idx_customer_id
on customers (customerid);

-- After Creating Index

select * from customers;
-- 196423 row(s) fetched - 0.809s (0.378s fetch), on 2026-12-16 at 10:49:13

select customerid
from customers;
-- output time
-- 196423 row(s) fetched - 0.346s (0.032s fetch), on 2026-12-15 at 17:50:27

select concat(Firstname,' ',LastName) as FullName
from customers;
-- output time
-- 196423 row(s) fetched - 0.318s (0.031s fetch), on 2026-12-16 at 10:46:43
