use example;

select * from employee;
exec sp_help employee;

--1.to rank the employee based on salary from every department
--with subquery
select * from (select * ,dense_rank() over (partition by department order by salary) as rnk from employee ) as t 
order by department asc;
--with cte 
with ranked as( select *,dense_rank() over ( partition by department order by salary desc) as rk from employee)
select * from ranked order by department asc;


select * from employee where salary in (select salary from employee group by salary having count(*)>1);

--2.to find the employees where salary is greater than  department average 
--in subquery
SELECT e. *, (select avg(salary) from employee where department=e.department) as avg_salary from employee e
WHERE Salary > (SELECT avg (Salary) FROM Employee WHERE department = e.department);
--in cte
with dept_avg_salary as (select department, avg(salary) as avg_salary from employee group by department)
SELECT * FROM employee e JOIN dept_avg_salary d ON e.department = d.department
WHERE e.Salary > d.avg_salary;

--3.to find number of employes in each department
--in subquery
SELECT * FROM Employee WHERE department IN (SELECT department FROM Employee GROUP BY department HAVING COUNT(*) > 2);
--in cte
WITH Dept_Count AS (SELECT department,COUNT(*) AS emp_count FROM Employee
GROUP BY department HAVING COUNT(*) > 2)
SELECT e.* FROM Employee e JOIN Dept_Count d ON e.department = d.department;

--4.to find highest salary in each department
--in subquery
select e.*,(select max(salary) from employee where department=e.department) as max_salary from employee e
where salary=(select max(salary) from employee where department=e.department);
--in cte
WITH max_dept_salary AS (SELECT department,max(salary)as max_salary FROM Employee
GROUP BY department )
SELECT e.* FROM Employee e JOIN max_dept_salary d ON e.department = d.department where e.salary=d.max_salary;

