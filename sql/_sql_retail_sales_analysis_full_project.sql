/* =====================================================================
   RETAIL SALES SQL PROJECT  (MySQL)
   Dataset : Retail_Sales.csv  (2,000 rows, 2022-01-01 to 2023-12-31)
   Notes on the data (checked before writing this script):
   - CSV header has a typo 'quantiy'; the table below uses 'quantity'.
   - gender has 4 values (Male, Female, M, F)  -> cleaned .
   - 3 rows have NULL price/quantity/cogs/total_sale -> handled .
   - total_sale = price_per_unit * quantity in every row.
   ===================================================================== */


/* ---------------------------------------------------------------------
  SETUP AND DATA CLEANING
   --------------------------------------------------------------------- */
   
create database retails;

use retails;

create table retail_sales
(
	transactions_id	INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT ,
	gender VARCHAR(20),	
    age INT,
	category VARCHAR(20), 	
    price_per_unit FLOAT,
	quantiy INT,
	cogs FLOAT,
    total_sale FLOAT
);

select
* from retail_sales;

# DATA CLEANING

select
* from retail_sales
where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or price_per_unit is null
or quantiy is null
or cogs is null
or total_sale is null;

set sql_safe_updates = 0;

# Delete rows containing Null values and empty strings   

Delete
	from retail_sales
	where transactions_id is null
	or sale_date is null
	or sale_time is null
	or customer_id is null
	or gender is null
	or age is null
	or category is null
	or price_per_unit is null
	or quantiy is null
	or cogs is null
	or total_sale is null;
    
# Replace M with Male and F with Female 
UPDATE retail_sales 
set gender = 'Male'
where gender = 'M';

UPDATE retail_sales 
set gender = 'Female'
where gender = 'F';

select
* from retail_sales;

alter table retail_sales 
rename column quantiy to quantity;

use retails;

/* ---------------------------------------------------------------------
                          BEGINNER :-
   --------------------------------------------------------------------- */
   
   # Q1. Show the first 10 transactions?   

select
* from retail_sales
order by transactions_id
limit 10;

# Q2. Show all sales made in the Clothing category ? 

select
* from retail_sales
where category = 'Clothing';

# Q3. Show all transactions where total_sale is greater than 1000 ?

select
* from retail_sales
where total_sale > 1000;

# Q4. List the 5 most expensive transactions ?

select
* from retail_sales
order by total_sale desc
limit 5;

# Q5. Show all sales to customers aged 18 to 25 ?

select
* from retail_sales
where age between 18 and 25 ;

# Q6. Show all Beauty sales where the quantity is 4 or more ?

select
* from retail_sales
where category = 'Beauty' and quantity >= 4;

# Q6. What is the total revenue?   (Basic)

select
sum(total_sale) as total_revenue
from retail_sales;

# Q7. What is the average customer age?

select
round(avg(age),2) as avg_customer_age
from retail_sales;

#Q8. Count the transactions per category ? 

select
category,
count(*) as count_per_category
from retail_sales 
group by category;

# Q9. Calculate total sales per category ?

select
category,
sum(total_sale) as sale_per_category
from retail_sales
group by category
order by category desc;

# Q10. How many unique customers bought from each category?

select
category,
count(distinct customer_id) as unique_customers
from retail_sales
group by category;

# Q11. Calculate profit per transaction (total_sale - cogs) and the total profit ?

select
transactions_id ,
round(total_sale - (cogs * quantity) ,2) as profit
from retail_sales;

select
round(sum(total_sale - (cogs * quantity)),2) as total_profit
from retail_sales;

# Q12 . Which category has the highest total profit? 

select
category,
round(sum((total_sale - (cogs * quantity))),2) as total_profit_category
from retail_sales 
group by category
order by round(sum((total_sale - (cogs * quantity))),2) desc
limit 1 ;

use retails;

/* ---------------------------------------------------------------------
                         INTERMEDIATE  :-
   --------------------------------------------------------------------- */
   
   # Q13. Which categories have total sales above 100,000 ?   

select
category,
sum(total_sale) as total_sales
from retail_sales 
group by category
having sum(total_sale) > 100000;

# Q14. Create age groups: under 25, 25-34, 35-49, 50+. Find the revenue per group ?

select
case 	
	when age < 25 then 'Under 25'
    when age between 25 and 34 then '25-34'
    when age between 35 and 49 then '35-49'
    else '50+' 
    end as age_group,
count(*) as transcation,
sum(total_sale) as revenue
from retail_sales
group by age_group
order by min(age);
    
# Q15. Classify each sale as Low (under 100), Medium (100-500) or High (over 500), and count each class ?

select
case 
	when total_sale < 100 then 'Low'
    when total_sale between 100 and 500 then 'Medium'
    else 'High'
    end as sale_class,
count(*) as transaction_count
from retail_sales
group by sale_class;

# Q16. Find the total sales for each month and year ?

select
year(sale_date) as sales_year,
month(sale_date) as sales_monthly,
sum(total_sale) as total_sales
from retail_sales
group by year(sale_date),
month(sale_date)
order by sales_year,
sales_monthly;

# Q 16. Find the busiest day of the week by number of transactions ?

select
dayname(sale_date) as day_of_week,
count(*) as transaction_count
from retail_sales
group by dayname(sale_date)
order by transaction_count desc;

# Q17. Create time shifts and count orders per shift: Morning (up to 12), Afternoon (12-17), Evening (after 17) ?

select
case
	when hour(sale_time) < 12 then 'Morning'
    when hour(sale_time) between 12 and 17 then 'Afternoon'
    else 'Evening'
    end as time_shifts,
count(*) as orders
from retail_sales
group by time_shifts;

# Q18. Find the top 5 customers by total spending ?

select
customer_id,
sum(total_sale) as total_spending
from retail_sales
group by customer_id
order by sum(total_sale) desc
limit 5;

# Q19. Calculate the profit margin % per category ?

select
category,
round(sum(total_sale -(quantity * cogs)) / sum(total_sale) * 100 ,2) as margin_pct
from retail_sales
group by category;


# Q20. Find all transactions where total_sale is above the overall average ?   (Intermediate+)

select
* from retail_sales
where total_sale > (select avg(total_sale) as avg_sale from retail_sales);

# Q21. Find customers whose total spending is above the average spending per customer ?

with customer_totals as 
(
select
	customer_id,
    sum(total_sale) as total_sales 
from retail_sales
group by customer_id
)
select
customer_id,
total_sales
from customer_totals
where total_sales > (select avg(total_sale) from retail_sales);

# Q22. find the best-selling month in each year (by average sale) ?

with monthly_sales as 
(
select
	year(sale_date) as yr,
    month(sale_date) as mnt,
    monthname(sale_date) as mntname,
    round(avg(total_sale),2) as avg_sale
from retail_sales
group by year(sale_date),
month(sale_date),
monthname(sale_date)
),
ranked as (
select
	* , 
    rank() over(partition by yr order by avg_sale desc) as rnked
from monthly_sales
)
select
yr,
mnt,
mntname,
avg_sale
from ranked
where rnked = 1;

# Q23. Find each category's share of total revenue as a percentage ?

SELECT category,
       sum(total_sale) AS revenue,
       round(sum(total_sale) / sum(sum(total_sale)) OVER () * 100, 2) AS pct_of_total
FROM retail_sales
GROUP BY category;

# Q24. Find customers who made only one purchase, and customers who made more than 5 ?

with customer_freq as
(
select
customer_id,
count(*) as total_count
from retail_sales
group by customer_id
)
select
case
	when total_count = 1 then '1 order'
    when total_count <= 5 then '2-5 orders'
    when total_count <= 15 then '6-15 orders'
    else 'More than 15 orders'
    end as bucket,
count(*) as customers
from customer_freq
group by bucket ;

# Q25. Find the average number of days between purchases for repeat customers ?

WITH gaps AS (
    SELECT customer_id,
           DATEDIFF(sale_date,
                    LAG(sale_date) OVER (PARTITION BY customer_id
                                         ORDER BY sale_date, sale_time)) AS gap_days
    FROM retail_sales
)
SELECT customer_id, ROUND(AVG(gap_days), 1) AS avg_days_between_orders
FROM gaps
WHERE gap_days IS NOT NULL
GROUP BY customer_id
ORDER BY avg_days_between_orders;

use retails;

/* ---------------------------------------------------------------------
                     WINDOW FUNCTIONS  :-
   --------------------------------------------------------------------- */
   
   
   # Q26. Rank customers by total spending with RANK() and DENSE_RANK() ?   

select
customer_id,
sum(total_sale) as total_sales,
rank() over(order by sum(total_sale) desc) as ranks,
dense_rank() over(order by sum(total_sale) desc) as dense_rnk
from retail_sales 
group by customer_id;

#Q 27. Find the top 3 customers in each category using ROW_NUMBER() or RANK() ?

with customers_sales as
(
select
category,
customer_id,
sum(total_sale) as total_spent
from retail_sales
group by category,
customer_id
),
ranked as 
(
select
*,
row_number() over(partition by category order by total_spent desc) as rn
from customers_sales
)
select
category,
customer_id,
total_spent,
rn
from ranked 
where rn <= 3 ;

# Q28. Calculate the running (cumulative) total of sales by date ?

with daily_sales as
(
select
sale_date,
sum(total_sale) as total_sales
from retail_sales 
group by sale_date
)
select
sale_date,
total_sales,
sum(total_sales) over(order by sale_date) as running_total
from daily_sales
group by sale_date,
total_sales;

use retails;

# Q29. Calculate a 7-day moving average of daily sales ?

with daily_sale as
(
select
	sale_date,
    sum(total_sale) as daily_sales
from retail_sales 
group by sale_date
)
select
sale_date,
daily_sales,
round(avg(daily_sales) over(order by sale_date
	rows between 6 preceding and current row),2) as weekly_sale
from daily_sale;

# Q30. Find each customer's first and last purchase date, and the gap between them ?

select
customer_id,
min(sale_date) as first_purchse,
max(sale_date) as last_purchase,
datediff(max(sale_date) , min(sale_date)) as active_days
from retail_sales
group by customer_id;

# Q31. Which customers who bought in one month came back the next month?    (Hard)

with monthly_activity as
(
select distinct
customer_id,
date_sub(sale_date, interval dayofmonth(sale_date) - 1 day) as mnt
from retail_sales
),
next_purchase as (
select
customer_id,
mnt,
lead(mnt) over(partition by customer_id order by mnt) as next_mnt
from monthly_activity
)
select
mnt,
count(customer_id) as active_customers,
count(case when next_mnt = date_add(mnt, interval 1 month) then 1 end) as returned_next_month,
round(count(case when next_mnt = date_add(mnt, interval 1 month) then 1 end) / count(customer_id) * 100,2) as retention_pct
from next_purchase
group by mnt
order by mnt;

# Q32. Which pairs of categories are most often bought by the same customer ?

with customer_categories as
(
select distinct
customer_id, 
sale_date, 
category 
from retail_sales
)
select a.category as category_1,
       b.category as category_2,
       COUNT(*)   as times_bought_together
from customer_categories as a
join customer_categories as b
  on a.customer_id = b.customer_id
 and a.sale_date   = b.sale_date
 and a.category    < b.category
group by a.category, b.category
order by times_bought_together desc;

# Q33, Find the best hour, day and month for sales, then recommend staffing or promotion times ?

select
hour(sale_time) as hr, 
count(*) as orders, 
sum(total_sale) AS revenue
from retail_sales 
group by hr 
order by revenue desc;

select 
dayname(sale_date) as weekday,
count(*) as orders, 
sum(total_sale) as revenue
from retail_sales 
group by weekday 
order by revenue desc;

select 
monthname(sale_date) AS month_name, 
count(*) as orders, 
sum(total_sale) as revenue
from retail_sales 
group by month_name
order by revenue desc;

# Q34. Which gender and age group generates the highest profit in each category?

with grp as 
(
select 
category,
gender,
CASE 
	WHEN age < 25 THEN 'Under 25'
	WHEN age BETWEEN 25 AND 34 THEN '25-34'
	WHEN age BETWEEN 35 AND 49 THEN '35-49'
	ELSE '50+' END AS age_group,
round(sum(total_sale - (cogs * quantity)),2) as profit
from retail_sales
group by 
category, 
gender, 
age_group
),
ranked as (
select *, 
rank() over(partition by category order by profit desc) as rnk
from grp
)
select 
category, 
gender, 
age_group, 
profit
from ranked
where rnk = 1;

# Q35. Compare sales by quarter across years and identify the strongest season ?

select
year(sale_date) as yr,
quarter(sale_date) as qtr,
sum(total_sale) as revenue,
round(sum(total_sale - (cogs * quantity)),2) as profit
from retail_sales
group by yr,
qtr
ORDER BY yr, qtr;