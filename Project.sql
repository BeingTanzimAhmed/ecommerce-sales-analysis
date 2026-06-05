-- CREATE DATABASE e_commerce
-- CHARACTER SET utf8mb4
-- COLLATE utf8mb4_unicode_ci;

-- use e_commerce;

-- CREATE TABLE customers (
--     customer_id VARCHAR(50) PRIMARY KEY,
--     customer_unique_id VARCHAR(50),
--     customer_zip_code_prefix INT,
--     customer_city VARCHAR(100),
--     customer_state VARCHAR(10)
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- CREATE TABLE orders (
--     order_id VARCHAR(50) PRIMARY KEY,
--     customer_id VARCHAR(50),
--     order_status VARCHAR(50),
--     order_purchase_timestamp DATETIME NULL,
--     order_approved_at DATETIME NULL,
--     order_delivered_carrier_date DATETIME NULL,
--     order_delivered_customer_date DATETIME NULL,
--     order_estimated_delivery_date DATETIME NULL
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- CREATE TABLE products (
--     product_id VARCHAR(50) PRIMARY KEY,
--     product_category_name VARCHAR(255),
--     product_name_length INT,
--     product_description_length INT,
--     product_photos_qty INT,
--     product_weight_g FLOAT,
--     product_length_cm FLOAT,
--     product_height_cm FLOAT,
--     product_width_cm FLOAT
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- CREATE TABLE sellers (
--     seller_id VARCHAR(50) PRIMARY KEY,
--     seller_zip_code_prefix INT,
--     seller_city VARCHAR(100),
--     seller_state VARCHAR(10)
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- CREATE TABLE payments (
--     order_id VARCHAR(50),
--     payment_sequential INT,
--     payment_type VARCHAR(50),
--     payment_installments INT,
--     payment_value FLOAT
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- CREATE TABLE reviews (
--     review_id VARCHAR(50),
--     order_id VARCHAR(50),
--     review_score INT,
--     review_comment_title TEXT,
--     review_comment_message TEXT,
--     review_creation_date DATETIME NULL,
--     review_answer_timestamp DATETIME NULL
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- CREATE TABLE order_items (
--     order_id VARCHAR(50),
--     order_item_id INT,
--     product_id VARCHAR(50),
--     seller_id VARCHAR(50),
--     shipping_limit_date DATETIME NULL,
--     price FLOAT,
--     freight_value FLOAT
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- SET GLOBAL local_infile = 1;

-- LOAD DATA LOCAL INFILE 'D:/Brazilian E-commerce dataset/olist_order_items_dataset.csv'
-- INTO TABLE order_items
-- CHARACTER SET utf8mb4
-- FIELDS TERMINATED BY ','
-- OPTIONALLY ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- SELECT COUNT(*) FROM order_items;

-- Total Revenue 
SELECT ROUND(SUM(payment_value),2) AS total_revenue
FROM payments;

-- Total Orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- Order Status Dist.
SELECT order_status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Top Customer Cities 
SELECT customer_city,
       COUNT(*) AS total_customers
FROM customers
GROUP BY customer_city
ORDER BY total_customers DESC
LIMIT 10;

-- Monthly Order Trend  
SELECT DATE_FORMAT(order_purchase_timestamp,'%Y-%m') AS month,
       COUNT(*) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;