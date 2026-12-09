use example;

exec sp_help employee;
select * from employee order by id asc;

INSERT INTO employee VALUES
(7, 'Rahul', 'it', 50000, 'hyderabad'),
(8, 'Priya', 'hr', 40000, 'bangalore'),
(9, 'Arjun', 'it', 60000, 'hyderabad'),
(10, 'Sneha', 'finance', 45000, 'chennai'),
(11, 'Kiran', 'hr', 35000, 'hyderabad'),
(12, 'Meena', 'it', 70000, 'bangalore'),
(13, 'Vikram', 'finance', 55000, 'chennai'),
(14, 'Anjali', 'it', 48000, 'hyderabad'),
(15, 'Rohit', 'hr', 65000, 'mumbai'),
(16, 'Divya', 'finance', 60000, 'bangalore');

SELECT * FROM employee e
WHERE salary > (SELECT AVG(salary) FROM employee WHERE department = e.department);

SELECT * FROM employee
WHERE department IN (SELECT department FROM employee WHERE salary > 60000);

SELECT * FROM employee e
WHERE EXISTS (SELECT 1 FROM employee e2 WHERE e2.fullname = 'Rahul'
      AND e.department = e2.department AND e.city = e2.city);


SELECT DISTINCT department FROM employee e
WHERE  NOT EXISTS ( SELECT * FROM employee e2 WHERE e2.department = e.department AND e2.salary > 60000);

SELECT * FROM employee
WHERE salary > ANY (SELECT salary FROM employee WHERE department = 'hr');

SELECT MAX(salary) AS second_highest_salary FROM employee WHERE salary<(SELECT MAX(salary) FROM employee);

