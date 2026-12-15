use sales_3nf;
show tables;
/*
customers
employees
order_items
orders
products
suppliers
 */

-- 1. INNER JOIN / JOIN
-- customers---> orders
select c.customer_name,c.customer_phone,o.order_date
from customers c 
inner join orders o 
on c.customer_id = o.customer_id ;

-- employees ---> orders
select e.employee_name,o.order_date
from employees e 
inner join orders o
on e.employee_id=o.employee_id;

-- suppliers ---> products
select s.supplier_name,s.supplier_country,p.product_name,p.product_category
from suppliers s
inner join products p
on s.supplier_id=p.supplier_id;

-- orders ---> order_items
select o.order_date,oi.quantity
from orders o 
inner join order_items oi
on o.order_id =oi.order_id;

-- order_items ---> products
select oi.shipping_date,oi.quantity,p.product_name
from order_items oi
inner join products p
on oi.product_id=p.product_id;


-- 2. left join

-- customers ---> orders
select c.customer_name, c.customer_phone, o.order_date
from customers c 
left join orders o 
on c.customer_id = o.customer_id;

-- employees ---> orders
select e.employee_name, o.order_date
from employees e 
left join orders o 
on e.employee_id = o.employee_id;

-- suppliers ---> products
select s.supplier_name, s.supplier_country, p.product_name, p.product_category
from suppliers s 
left join products p 
on s.supplier_id = p.supplier_id;

-- orders ---> order_items
select o.order_date, oi.quantity
from orders o 
left join order_items oi 
on o.order_id = oi.order_id;

-- order_items ---> products
select oi.shipping_date, oi.quantity, p.product_name
from order_items oi 
left join products p 
on oi.product_id = p.product_id;

-- 3. RIGHT JOIN

-- customers ---> orders
select c.customer_name, c.customer_phone, o.order_date
from customers c 
right join orders o 
on c.customer_id = o.customer_id;

-- employees ---> orders
select e.employee_name, o.order_date
from employees e 
right join orders o 
on e.employee_id = o.employee_id;

-- suppliers ---> products
select s.supplier_name, s.supplier_country, p.product_name, p.product_category
from suppliers s 
right join products p 
on s.supplier_id = p.supplier_id;

-- orders ---> order_items
select o.order_date, oi.quantity
from orders o 
right join order_items oi 
on o.order_id = oi.order_id;

-- order_items ---> products
select oi.shipping_date, oi.quantity, p.product_name
from order_items oi 
right join products p 
on oi.product_id = p.product_id;



-- 4. FULL OUTER JOINS
 -- (not supported by Mysql --> union of left and right join is called as full outer join )

/*
-- customers ---> orders
select c.customer_name, c.customer_phone, o.order_date
FROM customers c 
FULL OUTER JOIN orders o 
ON c.customer_id = o.customer_id;

-- employees ---> orders
select e.employee_name, o.order_date
from employees e 
FULL OUTER JOIN orders o 
ON e.employee_id = o.employee_id;

-- suppliers ---> products
select s.supplier_name, s.supplier_country, p.product_name, p.product_category
from suppliers s 
FULL OUTER JOIN products p 
on s.supplier_id = p.supplier_id;

-- orders ---> order_items
select o.order_date, oi.quantity
from orders o 
FULL OUTER JOIN order_items oi 
on o.order_id = oi.order_id;

-- order_items ---> products
select oi.shipping_date, oi.quantity, p.product_name
from order_items oi 
FULL OUTER JOIN products p 
on oi.product_id = p.product_id;
*/
-- customers ---> orders
select c.customer_name, c.customer_phone, o.order_date
from customers c 
left join orders o 
on c.customer_id = o.customer_id
union
select c.customer_name, c.customer_phone, o.order_date
from customers c 
right join orders o 
on c.customer_id = o.customer_id;

-- employees ---> orders
select e.employee_name, o.order_date
from employees e 
left join orders o 
on e.employee_id = o.employee_id
union
select e.employee_name, o.order_date
from employees e 
right join orders o 
on e.employee_id = o.employee_id;

-- suppliers ---> products
select s.supplier_name, s.supplier_country, p.product_name, p.product_category
from suppliers s 
left join products p 
on s.supplier_id = p.supplier_id
union
select s.supplier_name, s.supplier_country, p.product_name, p.product_category
from suppliers s 
right join products p 
on s.supplier_id = p.supplier_id;

-- orders ---> order_items
select o.order_date, oi.quantity
from orders o 
left join order_items oi 
on o.order_id = oi.order_id
union
select o.order_date, oi.quantity
from orders o 
right join order_items oi 
on o.order_id = oi.order_id;

-- order_items ---> products
select oi.shipping_date, oi.quantity, p.product_name
from order_items oi 
left join products p 
on oi.product_id = p.product_id
union
select oi.shipping_date, oi.quantity, p.product_name
from order_items oi 
right join products p 
on oi.product_id = p.product_id;


-- 5. CROSS JOINS

-- customers ---> orders
SELECT c.customer_name, c.customer_phone, o.order_date
from customers c 
cross join orders o;

-- employees ---> orders
select e.employee_name, o.order_date
from employees e 
cross join orders o;

-- suppliers ---> products
select s.supplier_name, s.supplier_country, p.product_name, p.product_category
from suppliers s 
cross join products p;

-- orders ---> order_items
Selec o.order_date, oi.quantity
FROM orders o 
cross join order_items oi;

-- order_items ---> products
select oi.shipping_date, oi.quantity, p.product_name
FROM order_items oi 
cross join products p;


 -- ADVANCED JOINING 
-- 1. ALTERNATIVE RIGHT JOIN
/*
-- customers ---> orders
select c.customer_name, c.customer_phone, o.order_date
from customers c 
right join orders o 
on c.customer_id = o.customer_id;

-- employees ---> orders
select e.employee_name, o.order_date
from employees e 
right join orders o 
on e.employee_id = o.employee_id;

-- suppliers ---> products
select s.supplier_name, s.supplier_country, p.product_name, p.product_category
from suppliers s 
right join products p 
on s.supplier_id = p.supplier_id;

-- orders ---> order_items
select o.order_date, oi.quantity
from orders o 
right join order_items oi 
on o.order_id = oi.order_id;

-- order_items ---> products
select oi.shipping_date, oi.quantity, p.product_name
from order_items oi 
right join products p 
on oi.product_id = p.product_id; */
-- CORESPONDING ALTERNATIVE RIGHT JOIN OF ABOVE RIGHT JOIN
-- customers ---> orders
select c.customer_name, c.customer_phone, o.order_date
from  orders o
LEFT JOIN  customers c
on c.customer_id = o.customer_id;

-- employees ---> orders
select e.employee_name, o.order_date
from  orders o 
LEFT join employees e
on e.employee_id = o.employee_id;

-- suppliers ---> products
select s.supplier_name, s.supplier_country, p.product_name, p.product_category
from products p 
LEFT join suppliers s 
on s.supplier_id = p.supplier_id;

-- orders ---> order_items
select o.order_date, oi.quantity
from  order_items oi
LEFT join  orders o
on o.order_id = oi.order_id;

-- order_items ---> products
select oi.shipping_date, oi.quantity, p.product_name
from  products p 
LEFT join order_items oi
on oi.product_id = p.product_id;

-- 2. LEFT ANTI JOIN
-- only left table data

-- customer ---> orders
select * from customers c 
left join orders o
on c.customer_id=o.customer_id
where o.customer_id IS NULL;

-- orders ---> employee
select * from employees e
left join orders o 
on e.employee_id=o.employee_id
where o.employee_id is null ;


-- 3. Right Anti Join
-- suppliers --> product
select * from suppliers as s
right join products as p
on s.supplier_id=p.supplier_id
where p.supplier_id is null;

-- orders ---> order_items
select * from orders as o
right join order_items as oi
on o.order_id =oi.order_id
where oi.order_id is null;

 -- 4. Full Anti Join

-- customers ---> orders
select c.customer_name, c.customer_phone, o.order_date
from customers c 
left join orders o 
on c.customer_id = o.customer_id

union 

select c.customer_name, c.customer_phone,o.order_date
from customers c
right join orders o
on c.customer_id=o.customer_id;


-- employees ---> orders
select e.employee_name, o.order_date
from employees e 
left join orders o 
on e.employee_id = o.employee_id

union 

select e.employee_name, o.order_date
from employees e 
right join orders o 
on e.employee_id = o.employee_id;

-- suppliers ---> products
select s.supplier_name, s.supplier_country, p.product_name, p.product_category
from suppliers s 
left join products p 
on s.supplier_id = p.supplier_id

union

select s.supplier_name, s.supplier_country, p.product_name, p.product_category
from suppliers s 
right join products p 
on s.supplier_id = p.supplier_id;

-- orders ---> order_items
select o.order_date, oi.quantity
from orders o 
left join order_items oi 
on o.order_id = oi.order_id

union 

select o.order_date, oi.quantity
from orders o 
right join order_items oi 
on o.order_id = oi.order_id;

-- order_items ---> products
select oi.shipping_date, oi.quantity, p.product_name
from order_items oi 
left join products p 
on oi.product_id = p.product_id

union 

select oi.shipping_date, oi.quantity, p.product_name
from order_items oi 
right join products p 
on oi.product_id = p.product_id;
 








