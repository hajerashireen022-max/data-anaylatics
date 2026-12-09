CREATE DATABASE CompanyDB;

USE CompanyDB;

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    City VARCHAR(50)
);
INSERT INTO Employees
(EmpID, EmpName, Department, Salary, City)
VALUES
(1, 'Rahul', 'IT', 50000, 'Hyderabad'),
(2, 'Priya', 'HR', 40000, 'Chennai'),
(3, 'Arun', 'IT', 60000, 'Bangalore'),
(4, 'Sneha', 'Finance', 45000, 'Hyderabad'),
(5, 'Kiran', 'IT', 55000, 'Mumbai');

SELECT * FROM Employees;
SELECT EmpName, Salary
FROM Employees;

