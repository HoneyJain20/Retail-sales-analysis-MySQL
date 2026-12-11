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