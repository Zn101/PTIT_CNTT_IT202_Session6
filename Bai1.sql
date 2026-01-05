CREATE DATABASE customer_manager;
USE customer_manager;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    city VARCHAR(255)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('pending', 'completed', 'cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Customers (full_name, city) VALUES
('Customer A', 'Hà Nội'),
('Customer B', 'TP.HCM'),
('Customer C', 'Hà Nội'),
('Customer D', 'Hà Nội'),
('Customer E', 'Hà Nội');

INSERT INTO Orders (customer_id, order_date, status) VALUES
(1, '2025-01-01', 'completed'),
(1, '2025-01-05', 'pending'),
(2, '2025-01-03', 'completed'),
(3, '2025-01-04', 'cancelled'),
(4, '2025-01-06', 'completed');

SELECT
Orders.order_id,
Customers.full_name,
Orders.order_date,
Orders.status
FROM Orders
JOIN Customers ON Orders.customer_id = Customers.customer_id;

SELECT
Customers.customer_id,
Customers.full_name,
COUNT(Orders.order_id) AS total_orders
FROM Customers
JOIN Orders ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.full_name;

SELECT
Customers.customer_id,
Customers.full_name,
COUNT(Orders.order_id) AS total_orders
FROM Customers
JOIN Orders ON Customers.customer_id = Customers.customer_id
GROUP BY Customers.customer_id, Customers.full_name