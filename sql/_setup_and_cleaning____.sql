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

