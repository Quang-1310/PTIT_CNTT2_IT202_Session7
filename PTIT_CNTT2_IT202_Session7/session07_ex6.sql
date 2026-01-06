CREATE database session07_ex6;

use session07_ex6;

CREATE table customers(
	id int primary key auto_increment,
    name varchar(255) not null,
    email varchar(255) not null
);

CREATE table orders(
	order_id int primary key auto_increment,
    customer_id int,
    order_date Date,
    total_amount decimal(10,2) check(total_amount >= 0)
);

INSERT INTO customers (name, email) VALUES 
('Nguyễn Văn An', 'an.nguyen@gmail.com'),
('Trần Thị Bình', 'binh.tran@yahoo.com'),
('Lê Hoàng Cường', 'cuong.le@outlook.com'),
('Phạm Minh Đức', 'duc.pham@gmail.com'),
('Hoàng Lan Anh', 'anh.hoang@gmail.com'),
('Đặng Quốc Huy', 'huy.dang@hotmail.com'),
('Vũ Thu Thảo', 'thao.vu@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES 
(1, '2024-01-10', 150.50),
(2, '2024-01-12', 2000.00),
(1, '2024-01-15', 50.25),
(3, '2024-01-16', 780.00),
(4, '2024-01-17', 120.00),
(5, '2024-01-18', 450.75),
(7, '2024-01-20', 99.99);

SELECT * 
FROM customers
WHERE id IN (
	SELECT customer_id 
    FROM (
		SELECT customer_id, SUM(total_amount)
		FROM orders
		GROUP BY customer_id
		HAVING SUM(total_amount) > (
								SELECT avg(total_spend)
								FROM (
										SELECT SUM(total_amount) as total_spend
										FROM orders
										GROUP BY customer_id
								) as table_sum
			)
    ) as tmp
);





