USE college;

SHOW TABLES;

DESCRIBE products_table;

DESCRIBE orders_table;

SELECT * FROM products_table;

SELECT * FROM orders_table;


use college;

select
o.order_id,
o.customer_name,
p.product_name,
p.price
from orders_table o 
join products_table p
on o.product_id = p.product_id;


SELECT
    p.product_name,
    o.order_id
FROM products_table p
LEFT JOIN orders_table o
ON p.product_id = o.product_id;


SELECT
    o.order_id,
    p.product_name,
    p.category
FROM orders_table o
JOIN products_table p
ON o.product_id = p.product_id
WHERE p.category = 'Electronics';


SELECT
    o.order_id,
    p.product_name,
    p.price
FROM orders_table o
JOIN products_table p
ON o.product_id = p.product_id
ORDER BY p.price DESC;

SELECT
    p.product_name,
    COUNT(o.order_id) AS total_orders
FROM products_table p
LEFT JOIN orders_table o
ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name;


SELECT
    p.product_name,
    SUM(o.quantity * p.price) AS revenue
FROM products_table p
JOIN orders_table o
ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name;


SELECT
    p.product_name,
    SUM(o.quantity * p.price) AS total_revenue
FROM products_table p
JOIN orders_table o
ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(o.quantity * p.price) > 2000;


SELECT DISTINCT
    o.customer_name
FROM orders_table o
JOIN products_table p
ON o.product_id = p.product_id
WHERE p.category = 'Fitness';