-- TASK 3: SQL FOR DATA ANALYSIS

USE ecommerce_db;

-- 1. SELECT
SELECT *
FROM customers;

-- 2. WHERE
SELECT *
FROM orders
WHERE order_date BETWEEN '2025-11-02' AND '2025-11-06';

-- 3. ORDER BY
SELECT *
FROM orders
ORDER BY order_date DESC;

-- 4. GROUP BY
SELECT
    p.category,
    SUM(oi.quantity) AS total_quantity
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_quantity DESC;

-- 5. Aggregate Functions
SELECT
    COUNT(*) AS total_orders,
    AVG(quantity) AS average_quantity,
    SUM(quantity) AS total_quantity
FROM order_items;

-- 6. INNER JOIN
SELECT
    o.order_id,
    c.full_name,
    o.order_date
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id;

-- 7. Customer Spending
SELECT
    c.full_name,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.full_name
ORDER BY total_spent DESC;

-- 8. Subquery
SELECT *
FROM order_items
WHERE quantity > (
    SELECT AVG(quantity)
    FROM order_items
);

-- 9. Create View
CREATE VIEW customer_spending AS
SELECT
    c.full_name,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.full_name;

-- 10. Use View
SELECT *
FROM customer_spending;

-- 11. Create Index
CREATE INDEX idx_orders_customer_id
ON orders(customer_id);