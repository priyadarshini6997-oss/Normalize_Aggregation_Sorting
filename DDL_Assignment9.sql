CREATE DATABASE employmentDB;
USE employmentDB;
CREATE TABLE OrdersRaw (
  order_id INT,
  customer_name VARCHAR(50),
  product_name VARCHAR(100),   
  price VARCHAR(50),         
  quantity VARCHAR(50)        
);
INSERT INTO OrdersRaw VALUES
(1, 'Ravi', 'Pen, Pencil', '5, 10', '2, 1'),
(2, 'Priya', 'Book', '50', '1'),
(3, 'Arun', 'Pen', '5', '3');
-- 1NF
CREATE TABLE Orders (
  order_id INT,
  customer_name VARCHAR(50),
  product_name VARCHAR(50),
  price DECIMAL(10,2),
  quantity INT
);
INSERT INTO Orders VALUES
(1, 'Ravi', 'Pen', 5, 2),
(1, 'Ravi', 'Pencil', 10, 1),
(2, 'Priya', 'Book', 50, 1),
(3, 'Arun', 'Pen', 5, 3);
-- 2NF
CREATE TABLE Customers (
  order_id INT PRIMARY KEY,
  customer_name VARCHAR(50)
);
INSERT INTO Customers VALUES
(1, 'Ravi'),
(2, 'Priya'),
(3, 'Arun');
CREATE TABLE Products (
  product_name VARCHAR(50) PRIMARY KEY,
  price DECIMAL(10,2)
);
INSERT INTO Products VALUES
('Pen', 5),
('Pencil', 10),
('Book', 50);
CREATE TABLE OrderDetails (
  order_id INT,
  product_name VARCHAR(50),
  quantity INT
);
INSERT INTO OrderDetails VALUES
(1, 'Pen', 2),
(1, 'Pencil', 1),
(2, 'Book', 1),
(3, 'Pen', 3);
-- 3NF
CREATE TABLE Employee (
  emp_id INT PRIMARY KEY,
  emp_name VARCHAR(50),
  basic_salary DECIMAL(10,2)
);
INSERT INTO Employee VALUES
(101, 'Meena', 30000),
(102, 'John', 35000),
(103, 'Varun', 28000);

SELECT AVG(price) AS avg_order_price
FROM Orders;

SELECT product_name,
       SUM(price * quantity) AS total_sales
FROM Orders
GROUP BY product_name;

SELECT product_name,
       SUM(price * quantity) AS total_sales
FROM Orders
GROUP BY product_name
ORDER BY total_sales DESC;



