

CREATE DATABASE PowerBI_Practice;
USE PowerBI_Practice;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    JoinDate DATE
);
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    OrderStatus VARCHAR(30),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Customers VALUES
(101,'Ravi','Hyderabad','Telangana','2025-01-10'),
(102,'Raj','Bangalore','Karnataka','2025-02-15'),
(103,'Amit','Chennai','Tamil Nadu','2025-03-20'),
(104,'Priya','Mumbai','Maharashtra','2025-04-12'),
(105,'Kiran','Pune','Maharashtra','2025-05-18'),
(106,'Suresh','Delhi','Delhi','2025-06-25'),
(107,'Anita','Hyderabad','Telangana','2025-07-10');


INSERT INTO Products VALUES
(1,'Laptop','Electronics',55000),
(2,'Mobile','Electronics',25000),
(3,'Keyboard','Accessories',1500),
(4,'Mouse','Accessories',800),
(5,'Monitor','Electronics',12000),
(6,'Printer','Electronics',18000);

INSERT INTO Orders VALUES
(1001,101,'2025-08-01','Delivered'),
(1002,102,'2025-08-05','Delivered'),
(1003,103,'2025-08-10','Pending'),
(1004,101,'2025-08-15','Delivered'),
(1005,104,'2025-08-20','Cancelled'),
(1006,105,'2025-09-01','Delivered'),
(1007,106,'2025-09-05','Pending'),
(1008,102,'2025-09-10','Delivered');

INSERT INTO OrderDetails VALUES
(1,1001,1,1,55000),
(2,1001,3,2,1500),
(3,1002,2,1,25000),
(4,1003,5,2,12000),
(5,1004,4,3,800),
(6,1005,6,1,18000),
(7,1006,1,1,55000),
(8,1007,2,2,25000),
(9,1008,3,4,1500),
(10,1008,4,2,800);


SELECT
    C.CustomerID,
    C.CustomerName,
    C.City,
    O.OrderID,
    O.OrderDate,
    O.OrderStatus
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID;

SELECT
    C.CustomerName,
    P.ProductName,
    P.Category,
    SUM(OD.Quantity) AS TotalQuantity,
    SUM(OD.Quantity * OD.UnitPrice) AS TotalSales
FROM Customers C
JOIN Orders O
    ON C.CustomerID = O.CustomerID
JOIN OrderDetails OD
    ON O.OrderID = OD.OrderID
JOIN Products P
    ON OD.ProductID = P.ProductID
GROUP BY
    C.CustomerName,
    P.ProductName,
    P.Category;

    SELECT
    COUNT(*) AS TotalRows,
    SUM(Quantity) AS TotalQuantity
FROM OrderDetails;