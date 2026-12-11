# Retail-sales-analysis-MySQL

## Project Overview

A retail company shared its customer transaction data and asked for an analysis built in SQL. This project cleans the data, answers a set of business questions of increasing difficulty, and summarizes the results as findings and recommendations.

Item	Detail   -  Transactions analyzed	1,997
Period	       - 2022-01-01 to 2023-12-31
Categories	   - 3 (Electronics, Clothing, Beauty)
Total revenue  -	911,720
Total profit	 - 423,463
Profit margin	  -46.4%

## Objectives
Clean and prepare the raw sales data for analysis.
Measure revenue, profit and margin by category.
Find sales patterns by quarter, month, weekday and time of day.
Understand customer behavior, loyalty and the value of top customers.
Compare performance by gender and age group.
Give the business clear, data-backed recommendations.

## Tools Used
MySQL for all data cleaning and analysis
CSV as the source data format

## Data Description
    Column                    	 Description
transactions_id	         Unique transaction number
sale_date, sale_time	      When the sale happened
customer_id               	Customer identifier
gender, age	                Customer demographics
category	                  Product category
price_per_unit	           Selling price of one unit
quantity	                 Units sold
cogs	                   Cost of goods sold, per unit
total_sale	             Sale value (price per unit x quantity)

## SQL Concepts Used
Data cleaning with UPDATE, DELETE and NULL handling
Aggregate functions: SUM, COUNT, AVG
GROUP BY and ORDER BY
Calculated columns for profit and profit margin
CASE WHEN for age groups and time-of-day groups
Date and time functions for year, quarter, month, weekday and hour
Percentages and growth rates 

## Business Questions
Which category earns the most revenue, and which earns the most profit?
Which category has the best profit margin?
How did revenue and profit change from 2022 to 2023?
Which quarters and months are the strongest and weakest, and does the margin change with the season?
Which weekday and which time of day are the busiest?
Who are the top customers, and how much profit do the top 10% bring?
How loyal are customers (orders per customer, categories bought)?
How many customers have not bought in a while?
How do gender and age group differ in revenue and profit?
Which gender and age group is the most profitable in each category?

## Key Findings
Categories :-
The three categories are close in revenue: Electronics 313,810 (34.42%), Clothing 311,070 (34.12%) and Beauty 286,840 (31.46%). Beauty trails Electronics by about 8.6%.
Clothing earns the most profit (143,949), even though Electronics has the most revenue.

Seasonality :-
Q4 is the strongest quarter (210,030 in 2022 and 184,160 in 2023). Q1 is the weakest (63,250 and 69,490).
Sales jump in September (+191.4% in 2022 and +138.9% in 2023).

Timing :-
Sunday has the highest revenue (153,800) and Tuesday the lowest (103,395).
Evening (after 17:00) brings 62.8% of revenue (572,420 from 1,275 orders). The busiest hour is 19:00 (232 orders, 109,460).
The afternoon is the weakest time of day at 8.7% of revenue.

Customers :-
The top customer (ID 3) made 76 orders worth 38,440 and 23,366.05 profit.
The top 10% of customers (16 people) bring 35.3% of all profit.
Customers are loyal: the average is 12.9 orders each, nobody bought only once, and 128 of 155 customers bought from all 3 categories.

Demographics :-
Women bring slightly more profit (217,782 vs 205,681), while men spend slightly more per sale (465.8 vs 447.6). The difference is small.
Customers aged 35-49 (about 282,135) and 50+ (about 282,845) bring the most revenue. Under 25 brings the least (149,160).

## Business Value
Plan for the peak season: build stock and staffing plans around September to December, when most revenue is earned.
Protect margin: find out why margins fall in the peak season (discounts or higher costs) and fix it.
Staff by demand: put the most staff on duty in the evening and on Sunday, and run promotions on Tuesday, the slowest day.
Reward top customers: start a loyalty or VIP program for the top 10% of customers, who bring 35.3% of profit.
Review Electronics: check its pricing and costs, since it sells the most but keeps the least of each sale.
Target the right groups: focus campaigns on customers aged 35+ and test an offer to grow the under-25 group.

## Conclusion
The business sells evenly across its three categories and has a loyal customer base, but revenue was nearly flat over the two years. Sales depend heavily on the last months of the year, and those months earn a lower margin. A small group of customers brings a large share of profit, and a sizable group has gone quiet. Better seasonal planning, protecting the peak-season margin, rewarding top customers and winning back inactive ones are the clearest ways to grow profit.
