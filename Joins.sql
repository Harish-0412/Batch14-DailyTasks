
-- 1. DATABASE & TABLE SETUP
CREATE DATABASE IF NOT EXISTS join_demo;
USE join_demo;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10, 2)
);

-- 2. INSERT SAMPLE DATA
-- Customer 3 (Karthik) has no orders; Order 104 belongs to non-existent customer 99
INSERT INTO customers VALUES 
(1, 'Arjun', 'Chennai'),
(2, 'Priya', 'Coimbatore'),
(3, 'Karthik', 'Madurai'),
(4, 'Meera', 'Chennai');

INSERT INTO orders VALUES 
(101, 1, '2026-11-01', 1500.00),
(102, 1, '2026-11-15', 2500.00),
(103, 2, '2026-11-20', 800.00),
(104, 99, '2026-11-25', 1200.00);


-- 3. JOIN QUERIES


-- A. INNER JOIN (Only matching records in both tables)
SELECT 
    c.customer_id, 
    c.customer_name, 
    o.order_id, 
    o.amount
FROM customers c
INNER JOIN orders o 
    ON c.customer_id = o.customer_id;

-- B. LEFT JOIN (All customers + matching orders)
SELECT 
    c.customer_id, 
    c.customer_name, 
    o.order_id, 
    o.amount
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id;

-- C. RIGHT JOIN (All orders + matching customers)
SELECT 
    c.customer_id, 
    c.customer_name, 
    o.order_id, 
    o.amount
FROM customers c
RIGHT JOIN orders o 
    ON c.customer_id = o.customer_id;

-- D. FULL OUTER JOIN (MySQL workaround using UNION)
SELECT 
    c.customer_id, 
    c.customer_name, 
    o.order_id, 
    o.amount
FROM customers c
LEFT JOIN orders o 
    ON c.customer_id = o.customer_id
UNION
SELECT 
    c.customer_id, 
    c.customer_name, 
    o.order_id, 
    o.amount
FROM customers c
RIGHT JOIN orders o 
    ON c.customer_id = o.customer_id;

-- E. CROSS JOIN (Cartesian product: every customer paired with every order)
SELECT 
    c.customer_name, 
    o.order_id
FROM customers c
CROSS JOIN orders o;

-- F. SELF JOIN (Customers located in the same city)
SELECT 
    a.customer_name AS customer_1, 
    b.customer_name AS customer_2, 
    a.city
FROM customers a
INNER JOIN customers b 
    ON a.city = b.city 
    AND a.customer_id < b.customer_id;