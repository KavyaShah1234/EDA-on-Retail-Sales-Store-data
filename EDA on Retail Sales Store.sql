select * from retail_sales;
LOAD DATA LOCAL INFILE 'C:/Users/Lenovo/Downloads/SQL Projects/retail_sales.csv'
INTO TABLE retail_sales
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from retail_sales limit 10;

select * from retail_sales where 
transactions_id is NULL
or sale_date is NULL
or sale_time is NULL
or customer_id is NULL
or gender is NULL
or age is NULL
or category is NULL
or quantity = 0
or price_per_unit =0
or cogs =0
or total_sale =0;

SELECT * FROM retail_sales
WHERE transactions_id = 679;

Delete from retail_sales where transactions_id is NULL
or sale_date is NULL
or sale_time is NULL
or customer_id is NULL
or gender is NULL
or age is NULL
or category is NULL
or quantity = 0
or price_per_unit =0
or cogs =0
or total_sale =0;

select count(*) from retail_sales;


-- EDA of retail_sales

select count(*) from retail_sales; -- find number of entries left

select count(distinct customer_id) from retail_sales; --finding unique customers

select count(transactions_id) from retail_sales;

select count(distinct transactions_id) from retail_sales;-- to check for duplicate transaction

select count(distinct category) from retail_sales; --checking categories

select category from retail_sales order by total_sale; --check which category is sold the most


--How have total sales changed month-over-month?
--(Revenue trends to spot growth or seasonality.)

select sum(total_sale), sale_date from retail_sales group by sale_date;

ALTER TABLE retail_sales
ADD COLUMN sale_year INT,
ADD COLUMN sale_month INT,
ADD COLUMN sale_day INT;

Update retail_sales
set sale_year = year(sale_date),
sale_month = month(sale_date),
sale_day = day(sale_date);

select * from retail_sales limit 10;

select sum(total_sale), sale_date from retail_sales group by sale_year,sale_month,sale_day;

SELECT 
    sale_year,
    sale_month,
    sale_day,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY sale_year, sale_month, sale_day
ORDER BY sale_year, sale_month, sale_day;

-- 1. How have total sales changed month-over-month? (Revenue trends to spot growth or seasonality)
-- 2. Which product categories generate the highest revenue?
-- 3. Who are the top 10 customers by total spending?
-- 4. Which days of the week have the highest sales?
-- 5. What is the average purchase value per transaction?
-- 6. How many unique customers shopped each month? (Customer retention/engagement)
-- 7. What is the distribution of sales by customer age group?
-- 8. Which product categories have the highest average order value?
-- 9. Are there seasonal peaks in specific product categories?
-- 10. Which customers have the most frequent transactions? (Potential loyalty program targets)
-- 11. What is the month-over-month revenue growth trend?
-- 12. What is the average revenue per customer (customer lifetime value proxy)?
-- 13. What is the revenue contribution of returning vs one-time customers?
-- 14. Which customers show the highest spending volatility?
-- 15. What percentage of revenue comes from high-value transactions (top 10% orders)?
-- 16. Which customers are trending up or down in spending over time?
-- 17. Which customers became inactive after initial purchases?
-- 18. Are there sudden spikes or anomalies in daily sales?
-- 19. What percentage of customers contribute to 80% of revenue?
-- 20. What is the average time gap between customer purchases?

-- 2. Which product categories generate the highest revenue?
select category, sum(total_sale) as total_sales from retail_sales group by category
order by sum(total_sale) desc;

-- 3. Who are the top 10 customers by total spending?
select customer_id, sum(total_sale) from retail_sales group by customer_id order by sum(total_sale) desc 
limit 10;

-- 4. Which days of the week have the highest sales?
select dayname(sale_date) as day_of_week, sum(total_sale) from retail_sales 
group by day_of_week
order by sum(total_sale) desc; --sunday has highest sales

-- 5. What is the average purchase value per transaction?
select avg(total_sale), transactions_id from retail_sales 
group by transactions_id
order by avg(total_sale) desc;

-- 6. How many unique customers shopped each month? (Customer retention/engagement)
select distinct count(customer_id) as number_of_customers, sale_month from retail_sales
group by sale_month
order by sale_month;
-- sales increases in the last three months indicating a seasonal trend

-- 7. What is the distribution of sales by customer age group?

UPDATE retail_sales
SET age = NULL
WHERE age = 0;

SELECT age, SUM(total_sale) AS total_sales
FROM retail_sales
WHERE age IS NOT NULL
GROUP BY age
ORDER BY age; --could be improved

-- 8. Which product categories have the highest average order value?

select category, avg(total_sale) from retail_sales
group by category
order by avg(total_sale) desc
limit 1;

SELECT category, AVG(order_total) AS avg_order_value
FROM (
    SELECT transactions_id, category, SUM(total_sale) AS order_total
    FROM retail_sales
    GROUP BY transactions_id, category
) t
GROUP BY category
ORDER BY avg_order_value DESC; --gives same result as above query

-- 9. Are there seasonal peaks in specific product categories?

select category, sum(total_sale), sale_month
from retail_sales
group by category, sale_month
order by category; --better than order by total_sale

-- 10. Which customers have the most frequent transactions? (Potential loyalty program targets)

select customer_id, count(transactions_id)
from retail_sales
group by customer_id
order by count(transactions_id) desc
limit 10;

SELECT customer_id, SUM(total_sale) AS total_spent
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10; --refined by total spenders and not frequent shoppers.

-- 11. What is the month-over-month profit growth trend?

select sale_year as Year , sale_month as Month, round(sum((total_sale - cogs)), 2) as profit
from retail_sales
group by sale_year, sale_month
order by sale_year, sale_month

-- 12. What is the average revenue per customer?

select customer_id, round(avg(total_sale),2) as avg_total_sale
from retail_sales
group by customer_id
order by avg_total_sale desc --gives us idea about LTV of customer

-- 13. What is the revenue contribution of returning vs one-time customers?

select customer_id, count(customer_id) as total_sale
from retail_sales
group by customer_id
order by count(customer_id) -- no one time customer

-- comparing the same for less than equal to 10 time and more than 10 time

with customer_transactions as 
(select customer_id, count(*) as transaction_count, sum(total_sale) as revenue from retail_sales group by customer_id),
customer_groups as 
(select case 
    when transaction_count<10 then 'less than 10 transactions'
    else '10+ transactions'
    end as customer_type, revenue from customer_transactions
)
select customer_type,round(sum(revenue),2) as total_revenue, round(sum(revenue)*100/(select sum(revenue) from customer_transactions),2) as revenue_percentage
from customer_groups
group by customer_type

-- 14. Which customers show the highest spending volatility?

select customer_id, count(*) as transactions, round(stddev(total_sale),4) as Volatility from retail_sales
group by customer_id -- there are quite a few customers with high volatility so the store should introduce a discount 
-- above some fixed ammount so people are incentivised to have a minimumorder value

-- 15. What percentage of revenue comes from high-value transactions (top 10% orders)?

with percentage_table as (
    select customer_id, sum(total_sale) as total_sale, round((100*sum(total_sale)/(select sum(total_sale) from retail_sales)),4) as percentage from retail_sales
group by customer_id
order by percentage desc
limit 16 )
select sum(percentage) from percentage_table --top 10% of the customers contribute around 30.28% of the total revenue
-- store should introduce some kind of point reward system where after spending x amount the customers get some reward
-- also to get the detailed table run the query below 

select customer_id, sum(total_sale) as total_sale, round((100*sum(total_sale)/(select sum(total_sale) from retail_sales)),4) as percentage from retail_sales
group by customer_id
order by percentage desc
limit 16 -- this would give the table of customer id and their contribution in revenue

-- 16. Which customers are trending up or down in spending over time?

select customer_id, sale_date, total_sale from retail_sales
order by sale_date, total_sale desc-- trend will be visible in visual graph

-- 17. Which customers became inactive after initial purchases? 

--technically none cause the minimum transaction_count for the dataset is 2 

--(modifeid to 5 purchases)

select customer_id, count(customer_id) as no_of_transaction from retail_sales
group by customer_id
having count(customer_id) <=5
order by no_of_transaction --these are the customers that became inactive after 5 purchases
--we should track their last purchase and see if they still live in the locality if yes, then off them a returning discount

-- 18. Are there sudden spikes or anomalies in daily sales?

with revenue_table as (
    select sale_date, sum(total_sale) as revenue, lag(sum(total_sale),1) over (order by sale_date) as previous_days_revenue 
from retail_sales
group by sale_date)
select sale_date, round((previous_days_revenue - revenue)*100/nullif(previous_days_revenue,0),3) as percentage_change, case when (previous_days_revenue - revenue)*100/previous_days_revenue > 100 or(previous_days_revenue - revenue)*100/previous_days_revenue <-50 then 'Abnormal'
    else 'Normal'
    end as status
from revenue_table

-- 19. What percentage of customers contribute to 80% of revenue?

with abc as (select customer_id, sum(total_sale) as total_sale,
round(100 * sum(total_sale) /(select sum(total_sale) from retail_sales),4) as percentage
    from retail_sales
    group by customer_id),
def as (select customer_id, percentage, sum(percentage) over (order by total_sale desc) as cumulative_percentage
    from abc)
select
    count(*) as customers_needed, round(100 * count(*) /(select count(distinct customer_id) from retail_sales),2) as customer_percentage
from def
where cumulative_percentage <= 80

-- 20. What is the average time gap between customer purchases?

with date_table as(
    select customer_id, sale_date, lag(sale_date, 1) over (partition by customer_id order by sale_date) as previous_sale_date
    from retail_sales
)
select customer_id, avg((datediff(sale_date, previous_sale_date))) as difference_bw_purchases from date_table
group by customer_id --this gives avg time gap in between customer purchases (in days) for each customer

--for overall avg

with date_table as(
    select customer_id, sale_date, lag(sale_date, 1) over (partition by customer_id order by sale_date) as previous_sale_date
    from retail_sales
),

individual_avg as (select customer_id, avg((datediff(sale_date, previous_sale_date))) as difference_bw_purchases from date_table
group by customer_id)

select avg(difference_bw_purchases) as overall_avg from individual_avg


