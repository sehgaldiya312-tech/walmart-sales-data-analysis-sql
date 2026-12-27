DROP DATABASE walmartsales;
DROP DATABASE salesdatawalmart;
CREATE DATABASE project_walmart;
USE project_walmart;
CREATE TABLE project_walmart_table
(
invoice_id VARCHAR(30) NOT NULL PRIMARY KEY, 
branch VARCHAR(5) NOT NULL,
city VARCHAR(30) NOT NULL,
customer_type VARCHAR(30) NOT NULL,
gender VARCHAR(10) NOT NULL,
product_line VARCHAR(100) NOT NULL,
unit_price DECIMAL (10,2) NOT NULL,
quantity INT NOT NULL,
VAT FLOAT(6,4) NOT NULL,
total DECIMAL(12,4) NOT NULL,
date DATETIME NOT NULL,
time TIME NOT NULL,
payment_method VARCHAR(15) NOT NULL,
cogs DECIMAL(10,2) NOT NULL,
gross_margin_pct FLOAT(11,9),
gross_income DECIMAL(12,4) NOT NULL,
rating FLOAT(2,1));
SELECT*FROM project_walmart_table;
SELECT COUNT(*) AS toatl_rows FROM project_walmart_table;
SELECT*,
(CASE 
WHEN time BETWEEN '00:00:00' AND '12:00:00' THEN 'Morning'
WHEN time BETWEEN '12:00:01' AND '16:00:00' THEN 'Afternoon'
ELSE 'Evening'
END) AS TD FROM project_walmart_table;
ALTER TABLE project_walmart_table ADD COLUMN TD VARCHAR(20);
UPDATE project_walmart_table
SET TD = (CASE
    WHEN time BETWEEN '00:00:00' AND '12:00:00' THEN 'Morning'
    WHEN time BETWEEN '12:00:01' AND '16:00:00' THEN 'Afternoon'
    ELSE 'Evening'
END);


##dayname


ALTER TABLE project_walmart_table ADD COLUMN day_name VARCHAR(50);
UPDATE project_walmart_table SET day_name = DAYNAME(DATE);

##Month name

ALTER TABLE project_walmart_table ADD COLUMN month_name VARCHAR(50);
UPDATE project_walmart_table SET month_name = MONTHNAME(DATE);

## How many unique cities does the data have?

SELECT DISTINCT city FROM project_walmart_table;

## In which city is each branch?

SELECT 
	DISTINCT city,
    branch
FROM project_walmart_table;

##How many unique product lines does the data have?
SELECT DISTINCT product_line FROM project_walmart_table;

##What is the most selling product line
SELECT
	SUM(quantity) as qty,
    product_line
FROM project_walmart_table
GROUP BY product_line
ORDER BY qty DESC;

## Most common payment method
SELECT payment_method, COUNT(payment_method) FROM project_walmart_table GROUP BY payment_method;



## Which month has largest cogs
SELECT SUM(cogs), month_name FROM project_walmart_table GROUP BY month_name;


##What is the average rating of each product line

SELECT product_line, AVG(rating) FROM project_walmart_table GROUP BY product_line;


##What is the most common customer type?
SELECT customer_type, COUNT(customer_type) FROM project_walmart_table GROUP BY customer_type;


##what is the gender of most customers

SELECT gender, COUNT(gender) FROM project_walmart_table GROUP BY gender;

##what is the gender distribution per branch

SELECT gender, branch, COUNT(gender) as gender_count_per_branch FROM project_walmart_table GROUP BY gender, branch;





