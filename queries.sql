-- Task:
-- Create a database and tables to manage a simple e-commerce system. 
-- The system should have three tables: customers, orders, and products.

-- Requirements:
-- Create a database named ecommerce.
-- Create three tables: customers, orders, and products.
-- Insert some sample data into the tables.


CREATE DATABASE ecommerce;
-- Create customers table
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- Unique customer ID
    name VARCHAR(100) NOT NULL,           -- Customer name
    email VARCHAR(100) UNIQUE NOT NULL,   -- Customer email
    address VARCHAR(255)                  -- Customer address
);

-- Create orders table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,    -- Unique order ID
    customer_id INT,                      -- Customer who placed the order
    order_date DATE,                      -- Date of order
    total_amount DECIMAL(10,2),           -- Total order amount
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Create products table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- Unique product ID
    name VARCHAR(100) NOT NULL,           -- Product name
    price DECIMAL(10,2) NOT NULL,         -- Product price
    description VARCHAR(255)              -- Product description
);

-- Insert customers
INSERT INTO customers (name, email, address) VALUES
("Ravi", "ravi@gmail.com", "Banglore"),
("Ramya", "ramya@gmail.com", "Hyderabad"),
("Saritha", "saritha@gmail.com", "Chennai"),
("Jeevana", "jeevana@gmail.com", "Chennai"),
("Pooja", "pooja@gmail.com", "Delhi"),
("Rahul", "rahul@gmail.com", "Banglore"),
("Sheshi", "sheshi@gmail.com", "Hyderabad"),
("Santhosh", "santhosh@gmail.com", "Delhi"),
("Ganesh", "ganesh@gmail.com", "Hyderabad"),
("Harish", "harish@gmail.com", "Banglore");

-- Insert orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, "2026-01-10", 120.00),
(2, "2026-01-12", 250.00),
(1, "2026-01-23", 80.00),
(4, "2025-012-18", 300.00),
(5, "2026-01-20", 150.00),
(3, "2025-12-30", 220.00),
(7, "2025-11-25", 90.00),
(8, "2026-02-07", 180.00),
(4, "2025-01-28", 270.00),
(10, "2025-01-30", 60.00);

-- Insert products
INSERT INTO products (name, price, description) VALUES
("Product A", "20.00", "Standard USB Charging Cable"),
("Product B", "40.00", "Scratch Resistant Screen Guard"),
("Product C", "60.00", "Adjustable Mobile Phone Grip"),
("Product D", "80.00", "Compact Storage Case for Earphones"),
("Product E", "100.00", "Dashboard Mobile Phone Holder"),
("Product F", "150.00", "In-Ear Earphones with Mic"),
("Product G", "180.00", "Protective Pouch for Power Banks"),
("Product H", "220.00", "Wireless Mouse for Laptop and PC"),
("Product I", "260.00", "Flexible Tripod for Mobile Phones"),
("Product J", "300.00", "Portable Mini Bluetooth Speaker");

-- Queries 

-- View all customers
SELECT * FROM customers;

--output
-- id	name	   email	         address
-- 1	Ravi	ravi@gmail.com	    Banglore
-- 2	Ramya	ramya@gmail.com	    Hyderabad
-- 3	Saritha	saritha@gmail.com	Chennai
-- 4	Jeevana	jeevana@gmail.com	Chennai
-- 5	Pooja	pooja@gmail.com	    Delhi
-- 6	Rahul	rahul@gmail.com	    Banglore
-- 7	Sheshi	sheshi@gmail.com	Hyderabad
-- 8	Santhosh santhosh@gmail.com	Delhi
-- 9	Ganesh	ganesh@gmail.com	Hyderabad
-- 10	Harish	harish@gmail.com	Banglore

-- View all products
SELECT * FROM products;

--output
-- id	name	email	         address
-- 1	Ravi	ravi@gmail.com	  Banglore
-- 2	Ramya	ramya@gmail.com	  Hyderabad
-- 3	Saritha	saritha@gmail.com	Chennai
-- 4	Jeevana	jeevana@gmail.com	Chennai
-- 5	Pooja	pooja@gmail.com	    Delhi
-- 6	Rahul	rahul@gmail.com	    Banglore
-- 7	Sheshi	sheshi@gmail.com	Hyderabad
-- 8	Santhosh santhosh@gmail.com	Delhi
-- 9	Ganesh	ganesh@gmail.com	Hyderabad
-- 10	Harish	harish@gmail.com	Banglore

-- View all orders
SELECT * FROM orders;

--output
-- id	customer_id	 order_date	  total_amount
-- 1	1	        2026-01-10	      120.0
-- 2	2	        2026-01-12	      250.0
-- 3	1	        2026-01-23	      80.0
-- 4	4	        2025-12-18	      300.0
-- 5	5	        2026-01-20	      150.0
-- 6	3	        2025-12-30	      220.0
-- 7	7	        2025-11-25	      90.0
-- 8	8	        2026-02-07	      180.0
-- 9	4	        2025-01-28	      270.0
-- 10	10	        2025-01-30	      60.0

--Retrieve all customers who have placed an order in the last 30 days.
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- output
-- id	name	      email	                 address
-- 1	Ravi	     ravi@gmail.com	        Banglore
-- 8	Santhosh	santhosh@gmail.com	     Delhi

-- Get total order amount for each customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id;

-- output
-- name	    total_spent
-- Ravi	        200.0
-- Ramya	    250.0
-- Saritha 	    220.0
-- Jeevana	    570.0
-- Pooja	    150.0
-- Sheshi	    90.0
-- Santhosh	    180.0
-- Harish	    60.0

-- Update price of Product C
UPDATE products
SET price = 45.00
WHERE name = "Product C";

--To view the price of Product C
SELECT name,price FROM products WHERE name="Product C";

-- output
-- name	       price
-- Product C	45.0

-- Add a new column discount to the products table.
ALTER TABLE products
ADD discount DECIMAL(5,2);

-- Apply a default discount to all products
UPDATE products
SET discount = 5.00;

-- Update discounts for selected products
UPDATE products
SET discount = 15.00
WHERE name IN ('Product B', 'Product C');

-- Apply discount based on product price
UPDATE products
SET discount = 20.00
WHERE price >= 250.00;

-- View all products
SELECT * FROM products;
--output
-- id	name	    price	description	                      discount
-- 1	Product A	20.0	Standard USB Charging Cable     	5.0
-- 2	Product B	40.0	Scratch Resistant Screen Guard	    15.0
-- 3	Product C	45.0	Adjustable Mobile Phone Grip	    15.0
-- 4	Product D	80.0	Compact Storage Case for Earphones	5.0
-- 5	Product E	100.0	Dashboard Mobile Phone Holder	    5.0
-- 6	Product F	150.0	In-Ear Earphones with Mic	        5.0
-- 7	Product G	180.0	Protective Pouch for Power Banks	5.0
-- 8	Product H	220.0	Wireless Mouse for Laptop and PC	5.0
-- 9	Product I	260.0	Flexible Tripod for Mobile Phones	20.0
-- 10	Product J	300.0	Portable Mini Bluetooth Speaker	    20.0

--Retrieve the top 3 products with the highest price.
select * FROM products ORDER BY price DESC LIMIT 3;

--output
-- id	name	    price	        description	               discount
-- 10	Product J	300.0	Portable Mini Bluetooth Speaker	    20.0
-- 9	Product I	260.0	Flexible Tripod for Mobile Phones	20.0
-- 8	Product H	220.0	Wireless Mouse for Laptop and PC	5.0

-- Add product_id column to orders table
ALTER TABLE orders
ADD COLUMN product_id INT;

-- Add foreign key constraint for product_id
ALTER TABLE orders
ADD CONSTRAINT fk_orders_product
FOREIGN KEY (product_id) REFERENCES products(id);

-- Update existing orders with product IDs
UPDATE orders SET product_id = 1 WHERE id = 1;
UPDATE orders SET product_id = 2 WHERE id = 2;
UPDATE orders SET product_id = 5 WHERE id = 3;
UPDATE orders SET product_id = 8 WHERE id = 4;
UPDATE orders SET product_id = 6 WHERE id = 5;
UPDATE orders SET product_id = 1 WHERE id = 6;
UPDATE orders SET product_id = 3 WHERE id = 7;
UPDATE orders SET product_id = 9 WHERE id = 8;
UPDATE orders SET product_id = 4 WHERE id = 9;
UPDATE orders SET product_id = 8 WHERE id = 10;

-- Get names of customers who ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN products p ON o.product_id = p.id
WHERE p.name = 'Product A';

--output
-- name
-- Ravi
-- Saritha

-- Join the orders and customers tables to retrieve the customer's name and order date for each order.
SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

--output
-- name	       order_date
-- Ravi	        2026-01-10
-- Ramya	    2026-01-12
-- Ravi	        2026-01-23
-- Jeevana	    2025-12-18
-- Pooja	    2026-01-20
-- Saritha	    2025-12-30
-- Sheshi	    2025-11-25
-- Santhosh	    2026-02-07
-- Jeevana	    2025-01-28
-- Harish	    2025-01-30

-- Retrieve the orders with a total amount greater than 150.00.
SELECT *
FROM orders
WHERE total_amount > 150.00;

--output
-- id	customer_id	order_date	total_amount	product_id
-- 2	  2	        2026-01-12	    250.0	        2
-- 4	  4	        2025-12-18	    300.0	        8
-- 6	  3	        2025-12-30	    220.0	        1
-- 8	  8	        2026-02-07	    180.0	        9
-- 9	  4	        2025-01-28	    270.0       	4

-- Normalize the database by creating a separate table for order items and updating the orders table to reference the order_items table.
-- Create order_items table for normalization
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,   -- Unique order item ID
    order_id INT,                        -- Related order
    product_id INT,                     -- Product in the order
    quantity INT NOT NULL,               -- Quantity ordered
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Drop foreign key constraint
ALTER TABLE orders
DROP FOREIGN KEY fk_orders_product;

-- Remove product_id from orders table
ALTER TABLE orders
DROP COLUMN product_id;

-- Insert sample order items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(1, 2, 1),
(2, 4, 1),
(3, 1, 1),
(4, 3, 2),
(5, 9, 3),
(6, 4, 1),
(7, 8, 1),
(4, 1, 3);

-- Retrieve the average total of all orders.
SELECT AVG(total_amount) AS average_order_value
FROM orders;

--output
-- average_order_value
-- 172.0










