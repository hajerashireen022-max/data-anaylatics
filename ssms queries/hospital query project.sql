CREATE DATABASE HospitalDB;

USE HospitalDB;

-- Department Table
CREATE TABLE Departments
( DepartmentID INT PRIMARY KEY IDENTITY(1,1),DepartmentName VARCHAR(100) NOT NULL);

INSERT INTO Departments VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('General Medicine');
select * from Departments;

-- Doctors Table
CREATE TABLE Doctors
(   DoctorID INT PRIMARY KEY IDENTITY(1,1),
    DoctorName VARCHAR(100),
    Specialization VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID));

INSERT INTO Doctors VALUES
('Rajesh','Cardiologist',1,80000),
('Priya','Neurologist',2,90000),
('Arun','Orthopedic',3,75000),
('Sneha','General Physician',4,60000);

select * from Doctors;

-- Patients Table
CREATE TABLE Patients
( PatientID INT PRIMARY KEY IDENTITY(1,1),
    PatientName VARCHAR(100),
    Gender VARCHAR(20),
    Age INT,
    Phone VARCHAR(15),
    City VARCHAR(100));

 INSERT INTO Patients VALUES
('Rahul','Male',30,'9876543210','Hyderabad'),
('Anjali','Female',25,'9876543211','Bangalore'),
('Kiran','Male',40,'9876543212','Chennai'),
('Priya','Female',28,'9876543213','Hyderabad');

select * from Patients;

-- Appointments Table
CREATE TABLE Appointments
(AppointmentID INT PRIMARY KEY IDENTITY(1,1),
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    Status VARCHAR(30),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID));

INSERT INTO Appointments VALUES
(1,1,'2026-12-10','Scheduled'),
(2,2,'2026-12-11','Completed'),
(3,3,'2026-12-12','Scheduled'),
(4,4,'2026-12-13','Cancelled');

select * from Appointments;

-- Bills Table
CREATE TABLE Bills
(BillID INT PRIMARY KEY IDENTITY(1,1),
   PatientID INT,
    Amount DECIMAL(10,2),
    PaymentStatus VARCHAR(30),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID));

 INSERT INTO Bills VALUES
(1,2000,'Paid'),
(2,3000,'Pending'),
(3,1500,'Paid'),
(4,2500,'Pending');

select * from Bills;

-- Display all patients
SELECT * FROM Patients;

-- Display all doctors
SELECT * FROM Doctors;

-- Display specific columns
SELECT PatientName, City FROM Patients;

-- Find Hyderabad patients
SELECT * FROM Patients WHERE City = 'Hyderabad';

-- Sort patients by age
SELECT * FROM Patients ORDER BY Age DESC;

-- Find top 2 patients
SELECT TOP 2 * FROM Patients;

--Aggregate Functions
-- Total patients
SELECT COUNT(*) AS TotalPatients FROM Patients;

-- Average doctor salary
SELECT AVG(Salary) AS AverageSalary FROM Doctors;

-- Highest doctor salary
SELECT MAX(Salary) AS HighestSalary FROM Doctors;

-- Total billing amount
SELECT SUM(Amount) AS TotalBilling FROM Bills;

--6. Joins
-- INNER JOIN
SELECT P.PatientName, A.AppointmentDate FROM Patients P
INNER JOIN Appointments A ON P.PatientID = A.PatientID;

-- LEFT JOIN
SELECT P.PatientName, A.AppointmentID FROM Patients P
LEFT JOIN Appointments A ON P.PatientID = A.PatientID;

-- RIGHT JOIN
SELECT D.DoctorName, A.AppointmentID FROM Doctors D
RIGHT JOIN Appointments A ON D.DoctorID = A.DoctorID;

-- Multiple table JOIN
SELECT P.PatientName, D.DoctorName, DP.DepartmentName, A.AppointmentDate FROM Appointments A
JOIN Patients P ON A.PatientID = P.PatientID
JOIN Doctors D ON A.DoctorID = D.DoctorID
JOIN Departments DP ON D.DepartmentID = DP.DepartmentID;

--Subqueries
-- Doctors earning above average salary
SELECT * FROM Doctors
WHERE Salary >(SELECT AVG(Salary) FROM Doctors);

-- Highest salary
SELECT * FROM Doctors
WHERE Salary =(SELECT MAX(Salary)FROM Doctors);

-- Patients who have appointments
SELECT * FROM Patients
WHERE PatientID IN(SELECT PatientID FROM Appointments);

--8. GROUP BY and HAVING
-- Total doctors in each department
SELECT DepartmentID, COUNT(*) AS TotalDoctors FROM Doctors
GROUP BY DepartmentID;

-- Departments having more than one doctor
SELECT DepartmentID, COUNT(*) AS TotalDoctors FROM Doctors
GROUP BY DepartmentID HAVING COUNT(*) > 1;

--9. CASE Statement
SELECT PatientName, Age,
    CASE
        WHEN Age < 18 THEN 'Child'
        WHEN Age BETWEEN 18 AND 40 THEN 'Adult'
        ELSE 'Senior'
    END AS AgeCategory
FROM Patients;

--10. Window Functions
-- ROW_NUMBER
SELECT DoctorName, Salary, ROW_NUMBER() OVER(ORDER BY Salary DESC) AS RowNum FROM Doctors;

-- RANK
SELECT DoctorName, Salary,
    RANK() OVER(ORDER BY Salary DESC) AS DoctorRank FROM Doctors;

-- DENSE_RANK
SELECT DoctorName,Salary,
    DENSE_RANK() OVER(ORDER BY Salary DESC) AS DenseRank FROM Doctors;

--11. CTE
-- Find doctors earning above average salary
WITH DoctorCTE AS
(
    SELECT * FROM Doctors
    WHERE Salary > (SELECT AVG(Salary) FROM Doctors)
)
SELECT *
FROM DoctorCTE;

--12. View
CREATE OR ALTER VIEW vw_PatientDetails
AS SELECT P.PatientName,P.City,A.AppointmentDate,A.Status FROM Patients P
JOIN Appointments A ON P.PatientID = A.PatientID;
GO
SELECT * FROM vw_PatientDetails;

--13. Stored Procedure
CREATE OR ALTER PROCEDURE sp_GetAllPatients
AS
BEGIN
    SELECT * FROM Patients;
END;
GO

EXEC sp_GetAllPatients;

--14. Trigger
CREATE TABLE PatientAudit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    PatientName VARCHAR(100),
    ActionDate DATETIME DEFAULT GETDATE()
);
GO

CREATE OR ALTER TRIGGER trg_PatientInsert
ON Patients
AFTER INSERT
AS
BEGIN
    INSERT INTO PatientAudit(PatientName)
    SELECT PatientName
    FROM inserted;
END;
GO



--15. Index
CREATE NONCLUSTERED INDEX IX_Patients_City
ON Patients(City);

--16. Transaction
BEGIN TRY
    BEGIN TRANSACTION;

    UPDATE Bills
    SET PaymentStatus = 'Paid'
    WHERE BillID = 2;

    COMMIT TRANSACTION;

    PRINT 'Payment updated successfully';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    SELECT ERROR_MESSAGE() AS ErrorMessage;
END CATCH;

select * from Bills;








