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