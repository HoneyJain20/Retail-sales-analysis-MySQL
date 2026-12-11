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