CREATE DATABASE db_25042026;
USE db_25042026;

CREATE TABLE customers (
	id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(255) NOT NULL,
    customer_type ENUM('Normal', 'VIP')
);

CREATE TABLE products (
	id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL CHECK(stock >= 0)
);

CREATE TABLE orders (
	id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled'),
    FOREIGN KEY (customer_id) REFERENCES customers (id)
);

CREATE TABLE order_details (
	id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK(quantity > 0),
    total_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders (id),
    FOREIGN KEY (product_id) REFERENCES products (id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901111111', 'Hanoi', 'VIP'),
('Tran Thi B', '0902222222', 'Ho Chi Minh', 'VIP'),
('Le Van C', '0903333333', 'Da Nang', 'Normal'),
('Pham Minh D', '0904444444', 'Can Tho', 'Normal'),
('Hoang Lan E', '0905555555', 'Hai Phong', 'Normal'),
('Dang Van F', '0906666666', 'Hue', 'Normal'),
('Bui Thi G', '0907777777', 'Vinh', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Sua Tuoi', 'Do uong', 15000, 50),
('Coca Cola', 'Do uong', 10000, 100),
('Banh Mi', 'Thuc pham', 20000, 30),
('Trung Ga', 'Thuc pham', 5000, 200),
('Gao Thom', 'Thuc pham', 200000, 20),
('Xa Bong', 'Hoa My Pham', 35000, 15),
('Dau Goi', 'Hoa My Pham', 120000, 10),
('Kem Danh Rang', 'Hoa My Pham', 45000, 25),
('Nuoc Loc', 'Do uong', 5000, 80),
('Khan Giay', 'Hoa My Pham', 15000, 0);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-03-01 08:00:00', 'completed'),
(2, '2024-03-01 09:30:00', 'completed'),
(3, '2024-03-02 10:00:00', 'cancelled'),
(4, '2024-03-02 14:00:00', 'completed'),
(5, '2024-03-03 15:00:00', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 30000), 
(1, 2, 1, 10000), 
(1, 3, 1, 20000),
(2, 4, 10, 50000), 
(2, 5, 1, 200000),                
(3, 6, 1, 35000), 
(3, 1, 2, 30000),                 
(4, 7, 1, 120000), 
(4, 8, 1, 45000), 
(4, 2, 5, 50000),
(5, 9, 2, 10000), 
(5, 4, 4, 20000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;