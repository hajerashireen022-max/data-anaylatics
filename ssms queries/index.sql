use example;

select * from employee;

EXEC sp_helpindex 'employee';



CREATE NONCLUSTERED INDEX IX_Employee_Department
ON Employee(Department);

SELECT *
FROM Employee
WHERE Department = 'it';

CREATE NONCLUSTERED INDEX IX_Employee_Department_City
ON Employee(Department, City);

SELECT *
FROM employee
WHERE Department = 'it'
AND City = 'hyderabad';

CREATE NONCLUSTERED INDEX IX_Employee_Department_Include
ON Employee(Department)
INCLUDE (fullname, Salary, City);

SELECT fullname, Salary, City
FROM Employee
WHERE Department = 'it';

drop index IX_Employee_Department on employee;

CREATE TABLE student_big
(
    id INT,
    name VARCHAR(100),
    email VARCHAR(150),
    age INT,
    city VARCHAR(50),
    joining_date DATE
);


CREATE OR ALTER PROCEDURE sp_fill_students
    @p_rows INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @i INT = 1;

    BEGIN TRY
        BEGIN TRANSACTION;

        WHILE @i <= @p_rows
        BEGIN
            INSERT INTO student_big
            (
                id,
                name,
                email,
                age,
                city,
                joining_date
            )
            VALUES
            (
                @i,
                CONCAT('student', @i),
                CONCAT('student', @i, '@gmail.com'),
                18 + (@i % 43),

                CASE
                    WHEN 1 + (@i % 5) = 1 THEN 'hyderabad'
                    WHEN 1 + (@i % 5) = 2 THEN 'benguluru'
                    WHEN 1 + (@i % 5) = 3 THEN 'mumbai'
                    WHEN 1 + (@i % 5) = 4 THEN 'chennai'
                    ELSE 'delhi'
                END,

                DATEADD(DAY, @i % 1500, '20200101')
            );

            SET @i = @i + 1;
        END;

        COMMIT TRANSACTION;
    END TRY

    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;

EXEC sp_fill_students @p_rows = 100;

select * from student_big;


SELECT COUNT(*) AS TotalStudents
FROM student_big;

create unique index uq_email on student_big(email);

select * from student_big where email='student7@gmail.com';

EXEC sp_helpindex 'student_big';


create index idx_joined on student_big(joining_date);
select * from student_big where joining_date>='2020-03-01' and joining_date<'2020-04-01';

create index idx_city_age_desc on student_big(city asc,age desc);
select TOP 5 *from student_big order by city,age desc;

ALTER INDEX idx_joined
ON student_big
DISABLE;

ALTER INDEX idx_joined
ON student_big
REBUILD;

SELECT
    name,
    object_id,
    is_disabled
FROM sys.indexes
WHERE name = 'idx_joined';

CREATE INDEX IDX_NAME ON student_big(name);
select * from student_big where name like 'student1%';


