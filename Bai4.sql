CREATE DATABASE product_manager;
USE product_manager;


CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE Order_Items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Products (product_name, price) VALUES
('Product 1', 1000000),
('Product 2', 1500000),
('Product 3', 2000000),
('Product 4', 800000),
('Product 5', 1200000);

INSERT INTO Order_Items (order_id, product_id, quantity) VALUES
(1, 1, 3),
(1, 2, 2),
(2, 1, 1),
(2, 3, 2),
(3, 3, 1),
(3, 4, 5),
(4, 5, 4),
(5, 2, 3),
(5, 5, 2);

SELECT
p.product_id,
p.product_name,
SUM(oi.quantity) AS total_sold
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

SELECT
p.product_id,
p.product_name,
SUM(oi.quantity * p.price) AS revenue
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

SELECT
p.product_id,
p.product_name,
SUM(oi.quantity * p.price) AS revenue
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity * p.price) > 5000000;

