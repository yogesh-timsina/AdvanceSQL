-- Performance Monitoring
SET STATISTICS TIME ON;
SELECT * FROM sales.customers;
SET STATISTICS TIME OFF;

SET STATISTICS TIME ON; -- Check execution time
SET NOCOUNT ON;         -- Disable "rows affected" message

-- Basic Customer Query
SELECT customer_id, first_name, last_name, phone, email, street, city, state, zip_code
FROM sales.customers;

SET STATISTICS TIME OFF;

------------------------------------------------------------
-- String Concatenation Examples
------------------------------------------------------------

-- Using CONCAT (handles NULLs safely)
SELECT CONCAT(first_name, ' ', last_name) AS customer_name
FROM sales.customers;

-- Using + operator (NULL-sensitive)
SELECT (first_name + ' ' + last_name) AS customer_name
FROM sales.customers;

-- Product name with price
SELECT CONCAT(product_name, '-----------', list_price)
FROM production.products;

-- With + operator (requires CAST for numeric)
SELECT product_name + '-----------' + CAST(list_price AS VARCHAR)
FROM production.products;

------------------------------------------------------------
-- Substring, Left, Right
------------------------------------------------------------

-- Extracting letters
SELECT first_name,
       SUBSTRING(first_name, 2, 3) AS extracted_letters,
       LEFT(first_name, 3) AS first_3_letters,
       RIGHT(first_name, 3) AS last_3_letters
FROM sales.customers;

-- Unique customer ID
SELECT CONCAT(customer_id, '-', SUBSTRING(first_name, 2, 3), '-', RIGHT(last_name, 2)) AS unique_customer_id
FROM sales.customers;

------------------------------------------------------------
-- Date Functions
------------------------------------------------------------

SELECT order_date,
       YEAR(order_date) AS y_date,
       MONTH(order_date) AS m_date,
       DAY(order_date) AS o_date,
       -- SQL / Tableau
       DATEPART(WEEK, order_date) AS week_number,
       DATEPART(WEEKDAY, order_date) AS weekday_num,
       DATEPART(QUARTER, order_date) AS quarter_num,
       DATENAME(MONTH, order_date) AS m_name,
       DATENAME(WEEKDAY, order_date) AS d_name,
       -- SQL / Power BI
       FORMAT(order_date, 'MMMM') AS order_month,
       FORMAT(order_date, 'dddd') AS day_name
FROM sales.orders;

select 
    order_date,required_date,ISNULL(shipped_date,GETDATE()),
    DATEDIFF(DAY,order_date,ISNULL(shipped_date,GETDATE())) as day_diff
from sales.orders;

--fill values temporary
--ISNULL / Coalesce

select
    shipped_date,ISNULL(shipped_date,GETDATE()) as filled_date
from sales.orders;

----
select
    shipped_date,ISNULL(shipped_date,GETDATE()) as filled_date,
    COALESCE(shipped_date,getdate())
from sales.orders;

select 
    order_date,required_date,ISNULL(shipped_date,GETDATE()) as shipped_date,
    DATEDIFF(DAY,order_date,ISNULL(shipped_date,GETDATE())) as day_diff,
    DATEADD(DAY,2,required_date) as date_added
from sales.orders;

