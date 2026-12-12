use ecommerce_analysis;


SELECT
    COUNT(DISTINCT p.product_id) AS total_products,
    COUNT(DISTINCT p.product_category_name) AS total_categories,
    COUNT(oi.order_item_id) AS total_items_sold
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id;

SELECT
    p.product_category_name AS category,
    COUNT(oi.order_item_id) AS total_items_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_category_name IS NOT NULL
GROUP BY p.product_category_name
ORDER BY total_items_sold DESC
LIMIT 10;

SELECT
    p.product_category_name AS category,
    COUNT(oi.order_item_id) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_sales
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_category_name IS NOT NULL
GROUP BY p.product_category_name
ORDER BY total_sales DESC
LIMIT 10;



SELECT
    COALESCE(p.product_category_name, 'Unknown') AS category,
    COUNT(DISTINCT p.product_id) AS total_products,
    COUNT(oi.order_item_id) AS total_items_sold,
    ROUND(COALESCE(SUM(oi.price), 0), 2) AS total_sales
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY category
ORDER BY total_items_sold DESC;
