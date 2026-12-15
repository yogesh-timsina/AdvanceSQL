use learning_sql;
select * from sales_data;
select column_name,data_type from information_schema.`COLUMNS`
where table_name='sales_data';
-- Performing Window Function Sales_data Table
-- find the total sales amount across all orders
select sum(total_amount) as total_sales
from sales_data;

-- find the total sales amount for each product
select product_name,product_id,sum(total_amount) as total_sales
from sales_data 
group by product_name,product_id;

-- Window Functions
-- aggregate functions
select 
product_name,product_id,
sum(total_amount) over(partition by product_id) as TotalSalesAmount
from sales_data;

select 
customer_id,customer_name,total_amount,
max(total_amount) over (partition by total_amount) as total_amount_of_customer
from sales_data;


-- Rank function
select 
product_name, product_id,total_amount,
Rank()over(order By total_amount desc ) as RankofTotalAmount
from sales_data;
-- Dense Rank 
SELECT 
product_name, 
product_id, 
total_amount,
DENSE_RANK() OVER (ORDER BY total_amount) AS RankofTotalAmount
FROM sales_data;

-- Both assign the exact same rank to identical values, but RANK() 
-- skips subsequent numbers to leave gaps(1 1 vayo vane next 2 navai 3 hunxa)
-- while DENSE_RANK() continues sequentially without gaps.(dense rank ma 1 1 vaye pani tespaxi 2 hunxa)

-- Row Number()
select customer_name,product_name,quantity,total_amount,
Row_number() over(
partition by product_name
order by total_amount Desc 
) as customer_row_no
from sales_data;
-- Percent_Rank
select customer_name,product_name,quantity,total_amount,
round(PERCENT_RANK() over(
partition by product_name
order by total_amount Desc 
),2
) as customer_pct_rank
from sales_data;

-- lead and lag
select *,
lag(total_amount) over(partition by product_category order by product_id ) as product_amount
from sales_data;
-- value of previous record is upload to alias column
-- if lag(total_amount, 2,0)-> 2 value previous then 0 

select *,
lead(total_amount) over(partition by product_category order by product_id ) as product_amount
from sales_data;

-- opposite of Lag()

-- First value
-- very first record extract from partition
select product_name,product_category,
FIRST_VALUE(product_name) over(partition by product_category order by total_amount) 
as most_sold_product
from sales_data;


















