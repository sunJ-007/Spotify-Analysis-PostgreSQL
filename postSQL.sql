DROP Table if exists retail_sales;
create table retail_sales(
						transactions_id	INT primary key,
						sale_date DATE,
						sale_time TIME,
						customer_id	INT,
						gender VARCHAR(15),
						age	INT,		
						category VARCHAR(15),
						quantiy	INT,
						price_per_unit FLOAT,
						cogs FLOAT,	
						total_sale FLOAT

);

select * from retail_sales
where 
	retail_sales.quantiy is null
	or
	retail_sales.price_per_unit is null
	or
	retail_sales.cogs is null
	or
	retail_sales.total_sale is null;

Delete from retail_sales
where 
	retail_sales.quantiy is null
	or
	retail_sales.price_per_unit is null
	or
	retail_sales.cogs is null
	or
	retail_sales.total_sale is null;

-- Data exploration

-- how many customers

select count(distinct customer_id) as total_customers from retail_sales

-- all transactions where category is clothing and quantity>10 in november

select * from retail_sales
where 
	retail_sales.category = 'Clothing'
	and
	TO_CHAR(retail_sales.sale_date, 'yyyy-mm') = '2022-11'
	and
	retail_sales.quantiy >=4

--total sales for each retail_sales.category

select category, sum(total_sale) from retail_sales
group by category

--avg age of customers who purchsed from beauty category

select Round(avg(age),2)
from retail_sales
where category = 'Beauty'

-- transactions where total sale>1000
select transactions_id from retail_sales
where total_sale>1000

--number of transactions by each gender in each category

select category, gender, count(transactions_id)
from retail_sales
group by category, gender

--avg sale in each month and best month in each YEAR
select * from
	(select EXTRACT(year from sale_date) as Year,
	EXTRACT(month from sale_date) as Month, 
	ROUND(AVG(total_sale)::numeric, 2) as Avg_sales,
	rank() over(partition by EXTRACT(year from sale_date) order by ROUND(AVG(total_sale)::numeric, 2) DESC) as rank
	from retail_sales
	group by Year, Month) as rank_table
where rank = 1;

--top 5 customers based on highest total sales
Select customer_id, sum(total_sale) as total_sales
from retail_sales
group by customer_id
order by total_sales DESC limit 5;

-- create shift and number of orders as per the shift

WITH shift_table as 
(Select *, 
	Case
		when EXTRACT(hour from sale_time) < 12 THEN 'Morning'
		when EXTRACT(hour from sale_time) BETWEEN 12 and 17 THEN 'Afternoon'
		else 'Evening'
	end as shift
from retail_sales)

SELECT shift, count(customer_id) 
from shift_table
group by shift






