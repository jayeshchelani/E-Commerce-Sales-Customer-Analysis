


USE ecommerce_analysis;
SHOW TABLES;
SELECT COUNT(*) FROM orders;

SELECT COUNT(*) FROM customers;

SELECT COUNT(*) FROM order_items;

SELECT COUNT(*) FROM products;
//


SELECT *
FROM orders
LIMIT 10;

SELECT *
FROM orders
WHERE order_status = 'delivered';


SELECT order_status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;


SELECT order_status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


SELECT
    COUNT(*) AS total_rows,
    SUM(order_purchase_timestamp IS NULL) AS missing_dates,
    SUM(order_status IS NULL) AS missing_status
FROM orders;

///

SELECT
    ROUND(SUM(price), 2) AS total_revenue
FROM order_items;

SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM orders;


SELECT
    ROUND(
        SUM(price) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM order_items;


SELECT
    ct.product_category_name_english AS category,
    COUNT(*) AS items_sold,
    ROUND(SUM(oi.price), 2) AS revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN category_translation ct
    ON p.product_category_name =
       ct.product_category_name
GROUP BY ct.product_category_name_english
ORDER BY revenue DESC
LIMIT 10;


SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_orders DESC;


SELECT
    DATE_FORMAT(
        o.order_purchase_timestamp,
        '%Y-%m'
    ) AS sales_month,
    ROUND(SUM(oi.price), 2) AS revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY sales_month
ORDER BY sales_month;

SELECT
    customer_unique_id,
    total_orders,
    RANK() OVER (
        ORDER BY total_orders DESC
    ) AS customer_rank
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) AS customer_summary;
