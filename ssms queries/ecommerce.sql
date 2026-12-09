
-- ============================================
-- E-COMMERCE DATABASE MANAGEMENT SYSTEM
-- RDBMS MINI PROJECT
-- Database: MySQL
-- ============================================

-- 1. CREATE DATABASE

CREATE DATABASE projectEcommerceDB;

USE projectEcommerceDB;

-- 2. CUSTOMERS TABLE
--identity is used as auto increment (1,1) for starting value,skip value

CREATE TABLE Customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY ,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    address VARCHAR(255)
);

-- 3. CATEGORIES TABLE

CREATE TABLE Categories (
    category_id INT IDENTITY(1,1) PRIMARY KEY ,
    category_name VARCHAR(100) NOT NULL
);

-- 4. PRODUCTS TABLE

CREATE TABLE Products (
    product_id INT IDENTITY(1,1) PRIMARY KEY ,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    price DECIMAL(10,2),
    stock INT DEFAULT 0,
    FOREIGN KEY (category_id)
        REFERENCES Categories(category_id)
);

-- 5. ORDERS TABLE

CREATE TABLE Orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY ,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);

-- 6. ORDER DETAILS TABLE

CREATE TABLE OrderDetails (
    order_detail_id INT IDENTITY(1,1) PRIMARY KEY ,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES Products(product_id)
);

-- 7. PAYMENTS TABLE

CREATE TABLE Payments (
    payment_id INT IDENTITY(1,1)PRIMARY KEY ,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(50),
    payment_status VARCHAR(30),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
);

-- ============================================
-- INSERT SAMPLE DATA
-- ============================================

-- CUSTOMERS

INSERT INTO Customers
(customer_name, email, phone, city, address)
VALUES
('Rahul', 'rahul@gmail.com', '9876543210',
 'Hyderabad', 'Madhapur'),
('Priya', 'priya@gmail.com', '9876543211',
 'Bangalore', 'Whitefield'),
('Amit', 'amit@gmail.com', '9876543212',
 'Chennai', 'Anna Nagar'),
('Sneha', 'sneha@gmail.com', '9876543213',
 'Hyderabad', 'Kukatpally');

-- CATEGORIES

INSERT INTO Categories (category_name)
VALUES
('Electronics'),
('Clothing'),
('Books'),
('Home Appliances');

-- PRODUCTS

INSERT INTO Products
(product_name, category_id, price, stock)
VALUES
('Laptop', 1, 55000, 10),
('Mobile Phone', 1, 25000, 20),
('T-Shirt', 2, 800, 50),
('Jeans', 2, 1500, 30),
('SQL Book', 3, 500, 40),
('Washing Machine', 4, 22000, 5);

-- ORDERS

INSERT INTO Orders
(customer_id, order_date, order_status, total_amount)
VALUES
(1, '2026-12-01', 'Delivered', 55000),
(2, '2026-12-02', 'Shipped', 25800),
(3, '2026-12-03', 'Pending', 2000),
(4, '2026-12-04', 'Delivered', 25000);

-- ORDER DETAILS

INSERT INTO OrderDetails
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(2, 2, 1, 25000),
(2, 3, 1, 800),
(3, 4, 1, 1500),
(3, 5, 1, 500),
(4, 2, 1, 25000);

-- PAYMENTS

INSERT INTO Payments
(order_id, payment_date, payment_method,
 payment_status, amount)
VALUES
(1, '2026-12-01', 'UPI', 'Paid', 55000),
(2, '2026-12-02', 'Credit Card', 'Paid', 25800),
(3, '2026-12-03', 'Cash', 'Pending', 2000),
(4, '2026-12-04', 'UPI', 'Paid', 25000);

-- ============================================
-- SQL QUERIES
-- ============================================

-- 1. DISPLAY ALL CUSTOMERS

SELECT * FROM Customers;

-- 2. DISPLAY ALL PRODUCTS

SELECT * FROM Products;

-- 3. DISPLAY PRODUCTS WITH CATEGORY NAMES

SELECT
    p.product_name,
    c.category_name,
    p.price,
    p.stock
FROM Products p
JOIN Categories c
ON p.category_id = c.category_id;

-- 4. DISPLAY CUSTOMER ORDERS

SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.order_status,
    o.total_amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;

-- 5. DISPLAY ORDER DETAILS

SELECT
    o.order_id,
    p.product_name,
    od.quantity,
    od.unit_price
FROM OrderDetails od
JOIN Orders o
ON od.order_id = o.order_id
JOIN Products p
ON od.product_id = p.product_id;

-- 6. TOTAL SALES

SELECT SUM(total_amount) AS Total_Sales
FROM Orders;

-- 7. HIGHEST PRICE PRODUCT

SELECT TOP 1 * 
FROM Products
ORDER BY price DESC;

-- 8. CUSTOMERS FROM HYDERABAD

SELECT *
FROM Customers
WHERE city = 'Hyderabad';

-- 9. TOTAL ORDERS PER CUSTOMER

SELECT
    c.customer_name,
    COUNT(o.order_id) AS Total_Orders
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- 10. PAYMENT DETAILS

SELECT
    o.order_id,
    c.customer_name,
    p.payment_method,
    p.payment_status,
    p.amount
FROM Payments p
JOIN Orders o
ON p.order_id = o.order_id
JOIN Customers c
ON o.customer_id = c.customer_id;

-- 11. PRODUCTS WITH LOW STOCK

SELECT *
FROM Products
WHERE stock < 10;

-- 12. PENDING ORDERS

SELECT *
FROM Orders
WHERE order_status = 'Pending';

-- 13. CATEGORY-WISE PRODUCT COUNT

SELECT
    c.category_name,
    COUNT(p.product_id) AS Total_Products
FROM Categories c
LEFT JOIN Products p
ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;

-- 14. UPDATE PRODUCT PRICE

UPDATE Products
SET price = 52000
WHERE product_id = 1;

-- 15. UPDATE ORDER STATUS

UPDATE Orders
SET order_status = 'Delivered'
WHERE order_id = 2;

-- 16. CREATE VIEW

CREATE VIEW Customer_Order_View AS
SELECT
    c.customer_name,
    c.email,
    o.order_id,
    o.order_date,
    o.total_amount,
    o.order_status
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;

-- 17. DISPLAY VIEW

SELECT * FROM Customer_Order_View;

-- ============================================
-- PROJECT COMPLETED
-- ============================================
