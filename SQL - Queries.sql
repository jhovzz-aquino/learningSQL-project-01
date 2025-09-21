-- Create the main Database
CREATE DATABASE IF NOT EXISTS sql_project ;

-- Create Retail Table
USE sql_project;

DROP TABLE IF EXISTS retail_sales;

CREATE TABLE IF NOT EXISTS retail_sales (
	transaction_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(15),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);


-- DATA CLEANING REMOVE NULL VALUES
SELECT 
	*
FROM
	retail_sales
WHERE
	transaction_id IS NULL OR
    sale_date IS NULL OR
    sale_time IS NULL OR
    gender IS NULL OR
	category IS NULL OR
    quantity = 0
;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM retail_sales
WHERE
transaction_id IS NULL OR
    sale_date IS NULL OR
    sale_time IS NULL OR
    gender IS NULL OR
	category IS NULL OR
    quantity = 0
;

SET SQL_SAFE_UPDATES = 1;

SELECT 
	COUNT(*)
FROM
	retail_sales;
    
-- DATA EXPLORATION

-- How many sales we have?

SELECT 
	COUNT(*) as total_sales 
FROM 
	retail_sales;
    
-- How many unique customers we have?

SELECT 
	COUNT(DISTINCT customer_id) as unique_customers 
FROM 
	retail_sales;
    
-- How many unique categories we have?

SELECT 
	DISTINCT category as unique_category 
FROM 
	retail_sales;
    
-- Data Analysis & Business Key Problems & Answers

-- Write a SQL query to retrive all columns for sales made on 2022-11-05

SELECT
	*
FROM
	retail_sales
WHERE
	sale_date = '2022-11-05';
    
-- Write a SQL query to retrive all transactions where the category is Clothing 
-- and the quantity sold is more than or equal to 4 in the month of Nov-22

SELECT
	*
FROM
	retail_sales
WHERE
	category = 'Clothing' AND
    quantity >= 4 AND
	(sale_date >= '2022-11-01' AND sale_date < '2022-12-01');
    
-- Write a SQL query to calculate the total sales (total_sale) for each category

SELECT
	category,
    SUM(total_sale) as total_sales,
    COUNT(transaction_id) as total_orders
FROM
	retail_sales
GROUP BY
	category
ORDER BY
	category DESC;
    
-- Write an SQL query to find the average age of customers who purchased items from the 'Beauty' category

SELECT
	ROUND(AVG(age) , 0) as average_age
FROM
	retail_sales
WHERE
	category = 'Beauty';
	
-- Write an SQL query to find all transactions where the total_sale is greater than 1000

SELECT 
	*
FROM
	retail_sales
WHERE
	total_sale > 1000;
    
-- Write an SQL query to find the total number of transactions (transaction_id) 
-- made by each gender in each category

SELECT
	category,
	gender,
    COUNT(transaction_id) as transactions_count
FROM
	retail_sales
GROUP BY
	category,
    gender
ORDER BY
	category;

-- Write an SQL query to calculate the average sale for each month. find out best selling month in each year
SELECT 
	year,
    month,
    average_sale
FROM (
	SELECT
		YEAR(sale_date) as year,
		MONTH(sale_date) as month,
		ROUND(AVG(total_sale), 2) as average_sale,
		RANK() OVER(PARTITION BY YEAR(sale_date) ORDER BY ROUND(AVG(total_sale), 2) DESC) as _rank
	FROM
		retail_sales
	GROUP BY
		year,
		month
) as t1
WHERE
	_rank = 1;
    
-- Write an SQL query to find the top 5 customers based on the highest total sales

SELECT
	customer_id,
    SUM(total_sale) as total_sales
FROM
	retail_sales
GROUP BY
	customer_id
ORDER BY
	total_sales DESC
LIMIT 5;

-- Write a SQL query to find the number of unique customers who purchased items from each category

SELECT
	category,
    COUNT(DISTINCT customer_id) as unique_buyers
FROM
	retail_sales
WHERE quantity > 0
GROUP BY
	category;
    
-- Write an SQL query to create each shift and number of orders 
-- (Example Morning <= 12, Afternoon Between 12 & 17, Evening > 17)

SELECT
    CASE
		WHEN HOUR(sale_time) <= 12
		THEN 'Morning'
        WHEN HOUR(sale_time) BETWEEN 12 AND 17
        THEN 'Afternoon'
        WHEN HOUR(sale_time) > 17
        THEN 'Evening'
        ELSE NULL
    END as shift,
    COUNT(transaction_id) as total_orders
FROM
	retail_sales
WHERE
	quantity > 0
GROUP BY
	shift
ORDER BY
	total_orders DESC;
    

    




