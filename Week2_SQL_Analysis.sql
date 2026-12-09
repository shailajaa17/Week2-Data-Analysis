
CREATE DATABASE week2_sales;
USE week2_sales;

CREATE TABLE sales (
    order_id INT,
    customer_name VARCHAR(100),
    order_date DATE,
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2),
    total_price DECIMAL(10,2),
    region VARCHAR(50)
);

SHOW TABLES;

USE week2_sales;

SELECT COUNT(*) AS total_records
FROM sales;

SELECT * FROM sales;

SELECT *
FROM sales
WHERE region = 'South';

SELECT
    customer_name,
    SUM(total_price) AS total_sales
FROM sales
GROUP BY customer_name
ORDER BY total_sales DESC;

SELECT
    customer_name,
    SUM(total_price) AS total_sales
FROM sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 5;

SELECT
    AVG(total_price) AS average_sales
FROM sales;

SELECT SUM(total_price) AS total_revenue
FROM sales;

SELECT COUNT(DISTINCT order_id) AS total_orders
FROM sales;

SELECT AVG(order_total) AS average_order_value
FROM (
    SELECT order_id, SUM(total_price) AS order_total
    FROM sales
    GROUP BY order_id
) AS order_summary;

SELECT
    order_id,
    total_price,
    CASE
        WHEN total_price >= 10000 THEN 'High'
        WHEN total_price >= 5000 THEN 'Medium'
        ELSE 'Low'
    END AS sales_category
FROM sales;

SELECT
    s.customer_name,
    s.order_id,
    s.total_price,
    c.customer_total
FROM sales s
JOIN (
    SELECT
        customer_name,
        SUM(total_price) AS customer_total
    FROM sales
    GROUP BY customer_name
) c
ON s.customer_name = c.customer_name
ORDER BY c.customer_total DESC;

SELECT
    order_id,
    customer_name,
    total_price
FROM sales
WHERE total_price > (
    SELECT AVG(total_price)
    FROM sales
)
ORDER BY total_price DESC;

