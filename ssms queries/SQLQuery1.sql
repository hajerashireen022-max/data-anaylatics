USE example;

SELECT * FROM student_big;

SELECT * FROM employee;


WITH avg_sal AS(
SELECT AVG(SALARY) AS avg_salary FROM employee)
SELECT e.fullname,e.department,e.salary,round(a.avg_salary,2) as company_avg 
from employee e cross join avg_sal a
where e.salary>a.avg_salary;


WITH hyd_students AS( SELECT id,name,age from student_big where city='hyderabad')
select * from hyd_students where age>=30;

with dept_avg(department,avg_salary,head_count) as(select department,avg(salary),count(*)
from employee group by department)
select department,round(avg_salary,2) as avg_salary,head_count from dept_avg
order by avg_salary desc;

with dept_to



exec sp_help employee;