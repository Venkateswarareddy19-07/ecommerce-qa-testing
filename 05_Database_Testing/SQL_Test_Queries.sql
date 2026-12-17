-- =====================================================
-- E-COMMERCE DATABASE TESTING
-- Database: ecommerce_test_db
-- DBMS: PostgreSQL
-- Total SQL Test Cases: 25
-- =====================================================


-- SQL_001: Verify customer records
SELECT * FROM customers
ORDER BY customer_id;


-- SQL_002: Verify product records
SELECT * FROM products
ORDER BY product_id;


-- SQL_003: Verify order records
SELECT * FROM orders
ORDER BY order_id;


-- SQL_004: Verify order item records
SELECT * FROM order_items
ORDER BY order_item_id;


-- SQL_005: Validate JOIN across related tables
SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    o.total_amount,
    o.order_status
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
ORDER BY o.order_id;


-- SQL_006: Validate stored order totals
SELECT
    o.order_id,
    o.total_amount AS stored_total,
    SUM(oi.quantity * oi.unit_price) AS calculated_total,
    CASE
        WHEN o.total_amount = SUM(oi.quantity * oi.unit_price)
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
ORDER BY o.order_id;


-- SQL_007: Check negative product prices or stock
SELECT *
FROM products
WHERE price < 0 OR stock < 0;


-- SQL_008: Check duplicate customer emails
SELECT
    email,
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;


-- SQL_009: Validate order item foreign key references
SELECT oi.*
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_id IS NULL
   OR p.product_id IS NULL;


-- SQL_010: Check mandatory fields for NULL values
SELECT
    (SELECT COUNT(*) FROM customers
     WHERE customer_name IS NULL OR email IS NULL)
        AS invalid_customers,
    (SELECT COUNT(*) FROM products
     WHERE product_name IS NULL
        OR price IS NULL
        OR stock IS NULL)
        AS invalid_products,
    (SELECT COUNT(*) FROM orders
     WHERE total_amount IS NULL
        OR order_status IS NULL)
        AS invalid_orders,
    (SELECT COUNT(*) FROM order_items
     WHERE quantity IS NULL
        OR unit_price IS NULL)
        AS invalid_order_items;


-- SQL_011: Validate order statuses
SELECT *
FROM orders
WHERE order_status NOT IN
    ('Pending', 'Processing', 'Completed', 'Cancelled');


-- SQL_012: Verify orders reference existing customers
SELECT o.*
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.customer_id IS NOT NULL
  AND c.customer_id IS NULL;


-- SQL_013: Attempt to insert duplicate customer email
-- Expected: UNIQUE constraint violation
-- Run separately because an error is expected.
INSERT INTO customers (customer_name, email, city)
VALUES ('Duplicate Customer', 'rahul@gmail.com', 'Hyderabad');


-- SQL_014: Attempt to insert negative product price
-- Expected: CHECK constraint violation
INSERT INTO products (product_name, category, price, stock)
VALUES ('Invalid Product', 'Testing', -500.00, 10);


-- SQL_015: Attempt to insert negative product stock
-- Expected: CHECK constraint violation
INSERT INTO products (product_name, category, price, stock)
VALUES ('Invalid Stock Product', 'Testing', 1000.00, -5);


-- SQL_016: Attempt to create an order with invalid customer ID
-- Expected: FOREIGN KEY constraint violation
INSERT INTO orders (customer_id, total_amount, order_status)
VALUES (999, 1000.00, 'Pending');


-- SQL_017: Attempt to insert an order item with invalid product ID
-- Expected: FOREIGN KEY constraint violation
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES (1, 999, 1, 500.00);


-- SQL_018: Attempt to insert zero order item quantity
-- Expected: CHECK constraint violation
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES (1, 1, 0, 500.00);


-- SQL_019: Attempt to insert negative order item unit price
-- Expected: CHECK constraint violation
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES (1, 1, 1, -500.00);


-- SQL_020: Attempt to insert negative order total
-- Expected: CHECK constraint violation
INSERT INTO orders (customer_id, total_amount, order_status)
VALUES (1, -500.00, 'Pending');


-- SQL_021: Verify order status distribution
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY order_status;


-- SQL_022: Calculate total revenue from completed orders
SELECT
    SUM(total_amount) AS total_completed_revenue
FROM orders
WHERE order_status = 'Completed';


-- SQL_023: Verify customers without orders
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- SQL_024: Verify products that have never been ordered
SELECT
    p.product_id,
    p.product_name
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;


-- SQL_025: Calculate total quantity sold for each product
SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY p.product_name;


-- =====================================================
-- END OF SQL TEST QUERIES
-- =====================================================

-- IMPORTANT:
-- SQL_013 through SQL_020 are negative test cases.
-- They are expected to return database constraint errors.
-- Do not execute them as a single batch.
-- They were individually executed and validated.