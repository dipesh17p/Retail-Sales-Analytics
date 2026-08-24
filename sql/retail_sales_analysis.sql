-- Retail Sales Analytics
-- Business Analysis SQL Queries

-- 1. Total Sales
SELECT
    SUM(sales) AS total_sales
FROM retail_sales;


-- 2. Total Profit
SELECT
    SUM(profit) AS total_profit
FROM retail_sales;


-- 3. Sales by Category
SELECT
    category,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;


-- 4. Profit by Category
SELECT
    category,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY category
ORDER BY total_profit DESC;


-- 5. Sales by Region
SELECT
    region,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY region
ORDER BY total_sales DESC;


-- 6. Sales by Customer Segment
SELECT
    segment,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY segment
ORDER BY total_sales DESC;


-- 7. Top 10 Products by Sales
SELECT
    product_name,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;


-- 8. Sales by Year
SELECT
    year,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY year
ORDER BY year;


-- 9. Sales by Sub-Category
SELECT
    sub_category,
    SUM(sales) AS total_sales
FROM retail_sales
GROUP BY sub_category
ORDER BY total_sales DESC;


-- 10. Average Discount and Total Profit by Category
SELECT
    category,
    AVG(discount) AS average_discount,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY category
ORDER BY total_profit DESC;