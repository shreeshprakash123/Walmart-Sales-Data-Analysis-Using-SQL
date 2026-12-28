-- Walmart Sales Data Analysis
-- Shreesh Prakash

-- Database Setup

CREATE DATABASE IF NOT EXISTS walmart_sales_db;

USE walmart_sales_db;

-- Raw Data Table

CREATE TABLE IF NOT EXISTS walmart_raw (
    invoice_id VARCHAR(30),
    branch VARCHAR(40),
    city VARCHAR(100),
    category VARCHAR(80),
    unit_price VARCHAR(25),
    quantity VARCHAR(15),
    `date` VARCHAR(24),
    `time` VARCHAR(24),
    payment_method VARCHAR(40),
    rating VARCHAR(15),
    profit_margin VARCHAR(20)
);

-- Import Walmart.csv into walmart_raw
-- before executing the remaining queries.

-- Data Preparation

CREATE TABLE IF NOT EXISTS walmart_sales (
    invoice_id INT UNSIGNED PRIMARY KEY,
    category VARCHAR(80) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    quantity INT UNSIGNED NOT NULL,
    rating DOUBLE NOT NULL,
    total DOUBLE GENERATED ALWAYS AS
    (unit_price * quantity) STORED
);

-- Data Cleaning

INSERT INTO walmart_sales
    (invoice_id, category, payment_method,
     unit_price, quantity, rating)

SELECT DISTINCT
    CAST(TRIM(r.invoice_id) AS UNSIGNED)
        AS id_number,
    TRIM(r.category),
    TRIM(r.payment_method),
    CAST(REPLACE(TRIM(r.unit_price), '$', '')
        AS DECIMAL(10,2)),
    CAST(TRIM(r.quantity) AS UNSIGNED),
    CAST(TRIM(r.rating) AS DECIMAL(4,1))

FROM walmart_raw AS r

WHERE NULLIF(TRIM(r.unit_price), '') IS NOT NULL
AND NULLIF(TRIM(r.quantity), '') IS NOT NULL
AND NULLIF(TRIM(r.invoice_id), '') IS NOT NULL
AND NULLIF(TRIM(r.category), '') IS NOT NULL
AND NULLIF(TRIM(r.payment_method), '') IS NOT NULL
AND NULLIF(TRIM(r.rating), '') IS NOT NULL

ORDER BY id_number

ON DUPLICATE KEY UPDATE
invoice_id = walmart_sales.invoice_id;


-- 1. Total Sales

SELECT SUM(s.total) AS Total_Sales
FROM walmart_sales AS s;


-- 2. Average Sales Per Transaction

SELECT AVG(s.total) AS Average_Sales
FROM walmart_sales AS s;


-- 3. Total Quantity Sold

SELECT SUM(s.quantity) AS Total_Quantity_Sold
FROM walmart_sales AS s;


-- 4. Average Sales by Category

SELECT
    s.category,
    AVG(s.total) AS Average_Sales
FROM walmart_sales AS s
GROUP BY s.category
ORDER BY Average_Sales DESC, s.category;


-- 5. Total Sales by Payment Method

SELECT
    s.payment_method,
    SUM(s.total) AS Total_Sales
FROM walmart_sales AS s
GROUP BY s.payment_method
ORDER BY Total_Sales DESC, s.payment_method;


-- 6. Average Customer Rating by Category

SELECT
    s.category,
    AVG(s.rating) AS Average_Rating
FROM walmart_sales AS s
GROUP BY s.category
ORDER BY Average_Rating DESC, s.category;
