---- Sub Query
/*
	multiple query lai marge garera auta query banaaunu=subquery


	TYPES
	---------
	1.single line subquery
	-> if inner query provides with single row and single column data.
	-> Comparision Operator

	2.multi line subquery
	-> if inner query provides with multiple row and single column data.
	-> In (for discrete or cateforical data),Any , ALL (for continuous data)

	3.correlated subquery
	->It is also used with multi row subquery
	->If required use Exists.

	Syntax
	------
	select * from table_name where col_name=(--Outer query
	
		select * from table_name where col_name=data--inner query
	);

	--Single row subquery
	-> find all order item details whose list price is less than average list price.
*/
select AVG(list_price) from sales.order_items;
select * from sales.order_items where list_price<1212.707871;
-- above is our query
--below is our sub query
select * from sales.order_items where list_price<(
select AVG(list_price) from sales.order_items
);

--Find second highest list price from order_items

select * from sales.order_items where list_price=(
	select max(list_price) from sales.order_items where list_price<(
		select max(list_price) from sales.order_items
		)
);

-- find 3rd day order form customer orders.
 select * from sales.orders where order_date=(
 select min(order_date) from sales.orders where order_date>(
 select min(order_date) from sales.orders where order_date>(
 select min(order_date) from sales.orders
 )
 )
 );
select * from sales.orders;

select 
* from sales.orders where DAY(order_date)in(
	select DAY(order_date) from sales.orders where DAY(order_date)=3
	);

	--Multi line sub Query
-- Find All the orders whose status is rejected or pending
select * from sales.orders WHERE order_status in(
select order_status from sales.orders where order_status in (1,3)
);

select 
	distinct sc.customer_id, sc.first_name,sc.last_name,sc.email,sc.state,sc.street
	from sales.customers sc
	join sales.orders so
	on sc.customer_id=so.customer_id
	where order_status in (1,3);

select 
	customer_id,first_name,last_name,email,state, street from sales.customers
where customer_id in (
select customer_id from sales.orders where order_status in (1,3));

-- Find customer details whose order status is either pending or rejected
--Their total spent price must be more than 3000 and product model year of 2018.
--(distinct lagaaunu parxa)
select 
	* from sales.customers sc
	join sales.orders so
	on sc.customer_id=so.customer_id
	join sales.order_items soi
	on so.order_id=soi.order_id
	join production.products pp
	on soi.product_id=pp.product_id
	where so.order_status in (1,3)
		and ((soi.list_price)*(soi.quantity)*(1-soi.discount))>3000
		and pp.model_year=2018;
--using subquery
select * from sales.customers where customer_id in(
	select customer_id from sales.orders where order_id in (
		select order_id from sales.order_items where product_id in (
		select product_id from production.products where model_year=2018
		)and ((list_price)*(quantity)*(1-discount))>3000
		)and order_status in (1,3)
		);
----------
set noCount On;
select 
CONCAT(sc.first_name,' ',sc.last_name) as customer_name,
		total_price
from
		(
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
) as data
join sales.customers sc
on data.customer_id =sc.customer_id;

/*

CTE(common table expressions)
Is CTE Temporary Table or Temporary Data Table?
-> Temporary Data Table
	With Cte_name as(
		query..
		)select *from Cte_name;

	With cte_name as (
	query..
	),
	cte_name2 as (
	query...
	)
	select * from cte_name2;
*/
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
),
customer_total_spent as(
	select 
		CONCAT(so.first_name,' ',so.last_name) as customer_name,
		total_price
	from product_order po
	join sales.customers so
	on po.customer_id=so.customer_id
	)
	select SUM(total_price) as total_spent from customer_total_spent;

	/*
	Window finctions

	*/
