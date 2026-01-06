CREATE database session07_ex2;

use session07_ex2;

CREATE table products(
	id int primary key auto_increment,
    name varchar(255) not null,
    price int check(price >= 0)
);

CREATE table order_items(
	order_id int primary key auto_increment,
	product_id int,
    quantity int check(quantity >= 0)
);

INSERT INTO products (name, price) VALUES 
('iPhone 15 Pro', 28000000),
('Samsung Galaxy S24', 22000000),
('MacBook Air M2', 25000000),
('AirPods Pro 2', 5500000),
('Bàn phím cơ AKKO', 1500000),
('Chuột Logitech MX Master 3S', 2300000),
('Màn hình Dell UltraSharp', 8900000);

INSERT INTO order_items (product_id, quantity) VALUES 
(1, 1), 
(3, 1), 
(4, 2),
(1, 1),
(5, 3), 
(7, 1), 
(6, 2); 

SELECT * from products
WHERE id IN (SELECT distinct product_id from order_items);