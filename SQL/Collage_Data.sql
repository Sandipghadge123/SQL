USE college;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    sku_code CHAR(8) UNIQUE NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0),
    stock_quantity INT DEFAULT 0 CHECK (stock_quantity >= 0),
    is_available BOOLEAN DEFAULT TRUE,
    category TEXT NOT NULL,
    added_on DATE DEFAULT (CURRENT_DATE),
    last_update TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO products
(name, sku_code, price, stock_quantity, is_available, category)
VALUES
('Wireless Mouse', 'WM123456', 699.99, 50, TRUE, 'Electronics'),
('Bluetooth Speaker', 'BS234567', 1499.00, 30, TRUE, 'Electronics'),
('Laptop Stand', 'LS345678', 799.50, 20, TRUE, 'Accessories'),
('USB-C Hub', 'UC456789', 1299.99, 15, TRUE, 'Accessories'),
('Notebook', 'NB567890', 99.99, 100, TRUE, 'Stationery'),
('Pen Set', 'PS678901', 199.00, 200, TRUE, 'Stationery'),
('Coffee Mug', 'CM789012', 299.00, 75, TRUE, 'Home & Kitchen'),
('LED Desk Lamp', 'DL890123', 899.00, 40, TRUE, 'Home & Kitchen'),
('Yoga Mat', 'YM901234', 499.00, 25, TRUE, 'Fitness'),
('Water Bottle', 'WB012345', 349.00, 60, TRUE, 'Fitness');

SELECT * FROM products;


select name, price from products;

select * from products where category = 'Electronics';

SELECT category FROM products GROUP BY category;

select category, COUNT(*) from products
group by category
having count(*) > 1;

SELECT * FROM products ORDER BY price ASC;

select * from products limit 3;

select name as item_name, price as item_price from products;

select distinct category from products;


select name, price from products
where price = (select min(price) from products);

select category, avg(price) as avg_price
from products
where category in ('Home & Kitchen', 'Fitness')
group by category;

select name, stock_quantity from products
where is_available = true
and stock_quantity > 50
and price != 299.00;


select category, MAX(price) as max_price
from products
group by category;

SELECT DISTINCT UPPER(category) AS category_upper
FROM products
ORDER BY category_upper DESC;




