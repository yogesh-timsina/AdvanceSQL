/*
1.Indexing 
2.Views
	- Normal View->Auto Update
	- Materialized view->doesnot auto update
3.Synonyms
4.Basic Stored Procedure
5.triggers

*/
-- Indexing
select * from production.products
where product_id=5;

select * from production.products
where product_name like '%Trek%';

create index idx_product_name on  production.products(product_name);

-- View
create view vw_product_order as
	with product_order as(
	select 
		so.customer_id,so.order_id,so.order_status,so.order_date,
		soi.list_price as order_price, soi.discount,soi.quantity,
		((soi.list_price)*(soi.quantity)*(1-soi.discount)) as total_price,
		pp.product_id,pp.product_name,pp.model_year,pp.list_price as product_price
	from sales.orders so
		join sales.order_items soi
		on so.order_id=soi.order_id
		join production.products pp
		on soi.product_id=pp.product_id
	where so.order_status in (1,3)
		and ((soi.list_price)*(soi.quantity)*(1-soi.discount))>3000
		and pp.model_year=2018
)
	select 
		CONCAT(so.first_name,' ',so.last_name) as customer_name,
		total_price
	from product_order po
	join sales.customers so
	on po.customer_id=so.customer_id;

	select * from vw_product_order;

	--Synonym 
	create synonym po for vw_product_order;
	select * from po;

	create or Alter procedure  usp_product_order as
		with product_order as(
	select 
		so.customer_id,so.order_id,so.order_status,so.order_date,
		soi.list_price as order_price, soi.discount,soi.quantity,
		((soi.list_price)*(soi.quantity)*(1-soi.discount)) as total_price,
		pp.product_id,pp.product_name,pp.model_year,pp.list_price as product_price
	from sales.orders so
		join sales.order_items soi
		on so.order_id=soi.order_id
		join production.products pp
		on soi.product_id=pp.product_id
	where so.order_status in (1,3)
		and ((soi.list_price)*(soi.quantity)*(1-soi.discount))>3000
		and pp.model_year=2018
)
	select 
		CONCAT(so.first_name,' ',so.last_name) as customer_name,
		total_price
	from product_order po
	join sales.customers so
	on po.customer_id=so.customer_id;

	exec usp_product_order;

	select * from production.products;
	-- write sp to filter  product data using model year.

	create or alter procedure usp_product_filter(
		@model_year INT, -- = paxi default value halna milxa
		@list_price Decimal(10,2)=999999.99
	) as 
		BEGIN
			select 
				*
			from production.products where model_year =@model_year
			and list_price<@list_price
	end;
exec usp_product_filter @model_year=2017, @list_price=1500;

select * from sales.customers;
-- Register Customer
create or alter procedure usp_register_customers (
	@firstName varchar(50),
	@lastName varchar(50),
	@email varchar(50),
	@ResponseMessage Varchar(100) output
) as 
	BEGIN
		IF Exists (select 1 from sales.customers where email =@email)
		BEGIN 
			SET @ResponseMessage='Email already exist.please use another email address to register into system.'
			RETURN
		END 

		INSERT INTO sales.customers (first_name,last_name,email)
		values(@firstName,@lastName,@email);
		SET @ResponseMessage=CONCAT('Customer With email address',@email,'registered.')

END;
Declare @output_message varchar(100)
exec usp_register_customers
	@firstName='Bob',
	@lastName='Marston',
	@email='debro.burks@yahoo.com',
	@ResponseMessage=@output_message output;

select @output_message as output;

select * from sales.customers
where email='debro.burks@yahoo.com'

-------
select * from sales.orders;

create or Alter Procedure usp_checkOrderStatus(
	@OrderId INT,
	@ResponseMessage Varchar(100) output
)
 as 
	BEGIN
		SET NOCOUNT ON;

		IF Not Exists (select 1 from sales.orders where order_id = @OrderId)
		BEGIN 
		   SET @ResponseMessage =CONCAT('NO order found with order id: ',@OrderID,'.')
		   RETURN
		END
		--Declaration of variable to store shipping date and Order Status.
		Declare @ShippingDate Date
		Declare @OrderStatus Tinyint
		-- store shipping date and order status value of specific given order id
		select 
			@ShippingDate=shipped_date,
			@OrderStatus=order_status
		from sales.orders where order_id=@OrderId;

		IF @ShippingDate is not null
		BEGIN
			set @ResponseMessage=CONCAT('Order ID: ',@OrderId,' Has been delivered to its destination.')
		END
		ELSE IF @OrderStatus=3
		BEGIN
			set @ResponseMessage=CONCAT('Order ID: ',@OrderId,'Has been rejected. ')
		END
		ELSE IF @OrderStatus=1
		BEGIN
			set @ResponseMessage=CONCAT('Order ID: ',@OrderId,'Is in Pending. ')
		END
		ELSE
		BEGIN
			set @ResponseMessage=CONCAT('Order ID: ',@OrderId,'Is in Process. ')
		END

	END;
	GO

declare @OutputMessage varchar(100)
exec usp_checkOrderStatus @OrderId=1, @ResponseMessage =@OutputMessage Output
select @OutputMessage as Order_Status_Message;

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

-- fill values temporary
-- ISNULL / Coalesce

select
    shipped_date,ISNULL(shipped_date,GETDATE()) as filled_date
from sales.orders;

select
    shipped_date,ISNULL(shipped_date,GETDATE()) as filled_date,
    COALESCE(shipped_date,getdate())
from sales.orders;

select 
    order_date,required_date,ISNULL(shipped_date,GETDATE()) as shipped_date,
    DATEDIFF(DAY,order_date,ISNULL(shipped_date,GETDATE())) as day_diff,
    DATEADD(DAY,2,required_date) as date_added
from sales.orders;

-- 5. trigeers  

drop trigger if exists my_trigger;

create trigger my_trigger
after insert on users
for each row
insert into user_log (user_id, name) values (new.id, new.name);

show triggers;
insert into users (name, email, gender, date_of_birth, salary)
values ('Test User', 'test1@example.com', 'Male', '2000-01-01', 50000);

select * from user_log;
