DROP DATABASE customer_manager;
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
    total_amount DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    status ENUM('pending', 'completed', 'cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Customers (full_name, city) VALUES
('Customer A', 'Hà Nội'),
('Customer B', 'TP.HCM'),
('Customer C', 'Hà Nội'),
('Customer D', 'Hà Nội'),
('Customer E', 'Hà Nội');

INSERT INTO Orders (customer_id, order_date, status, total_amount) VALUES
(1, '2025-01-01', 'completed', 10000),
(1, '2025-01-05', 'pending', 20000),
(2, '2025-01-03', 'completed', 30000),
(3, '2025-01-04', 'cancelled', 40000),
(4, '2025-01-06', 'completed', 50000);

SELECT
c.customer_id,
c.full_name,
SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

SELECT
c.customer_id,
c.full_name,
MAX(o.total_amount) AS max_order_value
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name;

SELECT
c.customer_id,
c.full_name,
SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;