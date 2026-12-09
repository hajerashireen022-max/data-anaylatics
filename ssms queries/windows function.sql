use example;

 select * from employee;

 select count(*) as total_employee, 
        sum(salary) as total_salary,
        avg(salary) as average_salary,
        max(salary) as avg_sal,
        min(salary) as minimumn_salary
        from employee
        group by city
        ;


        select *, 
               row_number() over(order by salary desc,fullname) as rn, 
               rank() over (order by salary desc)  as   rnk,
               dense_rank() over(order by salary desc) as dense_rnk
        from employee order by salary desc,fullname;

        select *,ntile(3) over (order by salary desc,fullname) as quartile
        from employee order by quartile,salary desc,fullname;
        

        select *, 
               round(percent_rank() over (order by salary),3)as pct_rnk,
               round(cume_dist() over (order by salary),3) as cume_rnk
               from employee order by salary,fullname;

               select *,
                      first_value(fullname) over w as highest_paid,
                      last_value(fullname) over w as last_default_frame,
                      last_value(fullname) over (w rows between unbounded preceding and unbounded following) as lowest_paid
                      from employee 
                      window w as (partition by department order by salary desc,fullname)
                      order by department ,salary desc,fullname;

   WITH CTE AS
(
    SELECT *,
           DENSE_RANK() OVER (
               PARTITION BY department
               ORDER BY salary DESC
           ) AS rn
    FROM employee
)
SELECT *
FROM CTE
WHERE rn = 2;

select *,
sum(salary) over (partition by department) as dept_total,
AVG(salary) OVER (PARTITION BY department) as avg_salary,
round(salary*100/sum(salary) over (partition by department),1) as pct_of_department,
count(*) over(partition by department) as dept_size
from employee
order  by department,salary desc, fullname;

select *, 
      sum(salary) over (order by salary rows unbounded preceding) as running_rows,
      sum(salary) over (order by salary range unbounded preceding) as running_range
      from employee
      order by salary ,running_rows;

      select *,
      rank() over w as dept_rank,
      sum(salary) over w as running_dept_total
      from employee
      window w as (partition by department order by salary desc ,fullname)
      order by department ,dept_rank,fullname;


      with ranked as (select *, DENSE_RANK() over (partition by department order by salary desc, fullname)as rn
                       from employee)
       select *from ranked where rn=1 order by department;

       select * from( select *, DENSE_RANK() over (order by salary desc)as dr
         from employee ) as t
         where dr=1;


         CREATE TABLE sales_monthly (
    sale_id INT IDENTITY(1,1) PRIMARY KEY,
    month_no INT,
    month_name VARCHAR(20),
    sales int
);

INSERT INTO sales_monthly (month_no, month_name, sales)
VALUES
(1, 'January', 10000),
(2, 'February', 20000),
(3, 'March', 15000),
(4, 'April', 30000),
(5, 'May', 25000),
(6, 'June', 35000),
(7, 'July', 28000),
(8, 'August', 40000),
(9, 'September', 45000),
(10, 'October', 38000),
(11, 'November', 50000),
(12, 'December', 60000);

SELECT *
FROM sales_monthly
ORDER BY month_no;

SELECT
    month_name,
    sales,
    LAG(sales) OVER (ORDER BY month_no) AS previous_month_sales
FROM sales_monthly;

SELECT
    month_name,
    sales,
    LEAD(sales) OVER (ORDER BY month_no) AS next_month_sales
FROM sales_monthly;


/* Find the difference between current and previous month's sales*/
SELECT
    month_name,
    sales,
    LAG(sales) OVER (ORDER BY month_no) AS previous_sales,
    sales - LAG(sales) OVER (ORDER BY month_no) AS sales_difference
FROM sales_monthly;

/*Calculate month-over-month sales growth percentage*/
SELECT
    month_name,
    sales,
    LAG(sales) OVER (ORDER BY month_no) AS previous_sales,
    ROUND(
        (sales - LAG(sales) OVER (ORDER BY month_no)) * 100.0 /
        NULLIF(LAG(sales) OVER (ORDER BY month_no), 0),
        2
    ) AS growth_percentage
FROM sales_monthly;


/*Find months where sales are greater than the previous month*/
WITH sales_data AS (
    SELECT
        month_name,
        month_no,
        sales,
        LAG(sales) OVER (ORDER BY month_no) AS previous_sales
    FROM sales_monthly
)
SELECT *
FROM sales_data
WHERE sales > previous_sales;


/*Find months where sales are less than the previous month*/
WITH sales_data AS (
    SELECT
        month_name,
        month_no,
        sales,
        LAG(sales) OVER (ORDER BY month_no) AS previous_sales
    FROM sales_monthly
)
SELECT *
FROM sales_data
WHERE sales < previous_sales;


/*Find sales from two months ago using LAG(sales, 2)*/
SELECT
    month_name,
    sales,
    LAG(sales, 2) OVER (ORDER BY month_no) AS sales_two_months_ago
FROM sales_monthly;


/*Find the next two months' sales using LEAD(sales, 2)*/
SELECT
    month_name,
    sales,
    LEAD(sales, 2) OVER (ORDER BY month_no) AS sales_after_two_months
FROM sales_monthly;

/*. Find the month with the highest sales*/
SELECT TOP 1 *
FROM sales_monthly
ORDER BY sales DESC;

WITH ranked AS (
    SELECT *,
           DENSE_RANK() OVER (ORDER BY sales DESC) AS rn
    FROM sales_monthly
)
SELECT *
FROM ranked
WHERE rn = 1;


/* Find consecutive months where sales increased*/
WITH sales_data AS (
    SELECT
        month_no,
        month_name,
        sales,
        LAG(sales) OVER (ORDER BY month_no) AS previous_sales
    FROM sales_monthly
)
SELECT
    month_name,
    sales,
    previous_sales,
    sales - previous_sales AS increase_amount
FROM sales_data
WHERE sales > previous_sales;


/*Find months where sales increased for 3 consecutive months*/
WITH sales_data AS
(
    SELECT
        month_no,
        month_name,
        sales,
        LAG(sales, 1) OVER (ORDER BY month_no) AS prev_sales,
        LAG(sales, 2) OVER (ORDER BY month_no) AS prev_2_sales,
        LAG(sales, 3) OVER (ORDER BY month_no) AS prev_3_sales
    FROM sales_monthly
)
SELECT
    month_name,
    sales,
    prev_sales,
    prev_2_sales,
    prev_3_sales
FROM sales_data
WHERE sales > prev_sales
  AND prev_sales > prev_2_sales
  AND prev_2_sales > prev_3_sales;

  /*Find months where sales were greater than both the previous month and the next month*/
  WITH sales_data AS
(
    SELECT
        month_no,
        month_name,
        sales,
        LAG(sales) OVER (ORDER BY month_no) AS prev_sales,
        LEAD(sales) OVER (ORDER BY month_no) AS next_sales
    FROM sales_monthly
)
SELECT
    month_name,
    sales,
    prev_sales,
    next_sales
FROM sales_data
WHERE sales > prev_sales
  AND sales > next_sales;

  /*Find the month with the highest sales growth percentage*/
  WITH sales_data AS
(
    SELECT
        month_no,
        month_name,
        sales,
        LAG(sales) OVER (ORDER BY month_no) AS prev_sales
    FROM sales_monthly
),
growth AS
(
    SELECT
        month_no,
        month_name,
        sales,
        prev_sales,
        ROUND(
            (sales - prev_sales) * 100.0 /
            NULLIF(prev_sales, 0), 2
        ) AS growth_percentage
    FROM sales_data
)
/*SELECT TOP 1 *
FROM growth
WHERE growth_percentage IS NOT NULL
ORDER BY growth_percentage DESC;*/
SELECT *
FROM growth
WHERE growth_percentage = (
    SELECT MAX(growth_percentage)
    FROM growth
);


