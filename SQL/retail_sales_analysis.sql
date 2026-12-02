SELECT VERSION();
Create database retail_sales;
show Databases;
use retail_sales;
Select Database();

Create table sales( 
transactions_id INT primary Key, 
sale_date DATE, 
sale_time TIME,
customer_id INT, 
gender varchar(10),
age int,
category varchar(50),
quantity INT, 
price_per_unit Decimal(10,2),
cogs Decimal(10,2),
total_sale decimal(10,2));

DESCRIBE sales;

SELECT COUNT(*) FROM sales;
SHOW VARIABLES LIKE 'local_infile';

select*from sales
limit 10;

select count(*) as missing_records
FROM sales 
Where transactions_id is null 
or sale_date is null 
or sale_time is null 
OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantity IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
   
   
   select transactions_id, count(*) AS duplicate_count 
   from sales
   group by transactions_id
   having count(*)>1;


select *from sales 
where age<18 or age >100;


Select * from sales 
where quantity<=0;

Select * from sales 
where price_per_unit<=0;

Select * from sales 
where total_sale<=0;

Select Count(distinct Customer_id)As total_customer 
from sales;

Select count(transactions_id)As total_transaction 
from sales;

Select sum(total_sale)As total_revenue
from sales;

Select Avg(total_sale) As average_sales_amount
from sales; 

Select MAX(total_sale) As highest_sale_amount 
from sales;


selecT MIN(total_sale) AS Minimum_sales_amount 
from sales;

Select category, sum(total_sale) As total_revenue 
from sales 
group by category
order by total_revenue  desc; 

Select category, sum(quantity) As total_quantity
from sales 
group by category 
order by total_quantity desc;

Select category, AVG(price_per_unit) As Avg_price 
from sales
group by category 
order by Avg_price desc;

Select Gender , Sum(Total_sale) AS total_revenue 
from sales 
Group by Gender 
order by total_revenue desc; 

Select gender , Count(*) as total_transaction
from sales
Group by gender 
order by total_transaction desc;

Select gender, Avg(total_sale) AS average_sale 
from sales 
group by gender 
order by average_sale desc; 


Select gender , Category , Sum(quantity) as total_quantity
from sales 
group by gender , category 
order by gender,  total_quantity desc; 

Select Month(sale_date) as month_number , sum(total_sale) as total_revenue 
from sales 
group by Month(sale_date) 
order by total_revenue desc; 

Select Monthname(sale_date) as month_name,sum(total_sale) as total_revenue 
from sales 
group by monthname(sale_date)
order by total_revenue desc;

Select Category, year(sale_date) , Sum(total_sale) as total_revenue 
from sales 
group by category , year(sale_date) 
order by total_revenue desc 
limit 1; 

Select customer_id , Sum(total_sale) as total_spending 
from sales 
group by customer_id
order by total_spending desc;

Select customer_id ,Count(*) as total_transaction 
from sales 
group by customer_id 
order by total_transaction desc
limit 5;

Select category, avg(age) as Average_age
from sales 
group by category 
order by average_age desc
;

SELECT
    HOUR(sale_time) AS sale_hour,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY HOUR(sale_time)
ORDER BY total_quantity DESC
LIMIT 1;

SELECT
    CASE
        WHEN HOUR(sale_time) < 12 THEN 'Morning'
        WHEN HOUR(sale_time) < 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,

    SUM(total_sale) AS total_revenue

FROM sales
GROUP BY shift
ORDER BY total_revenue DESC;

SELECT
    category,
    MAX(total_sale) AS highest_sale
FROM sales
GROUP BY category
ORDER BY highest_sale DESC;

SELECT
    gender,
    COUNT(*) AS total_transactions,
    SUM(total_sale) AS total_revenue
FROM sales
GROUP BY gender
ORDER BY total_revenue DESC;