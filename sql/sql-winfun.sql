-- window functions
create database winfun;
use winfun;

CREATE TABLE employees (
    employee_id   INT PRIMARY KEY,
    name          VARCHAR(100),
    department    VARCHAR(50),
    salary        DECIMAL(10,2),
    gender        CHAR(1)
);

INSERT INTO employees VALUES
(1,  'Alice Chen',       'Engineering', 95000, 'F'),
(2,  'Bob Martinez',     'Engineering', 95000, 'M'),  -- tie with Alice
(3,  'Carol White',      'Engineering', 88000, 'F'),
(4,  'David Kim',        'Engineering', 88000, 'M'),  -- tie with Carol
(5,  'Eva Patel',        'Engineering', 82000, 'F'),
(6,  'Frank Nguyen',     'Engineering', 75000, 'M'),
(7,  'Grace Lee',        'Sales',       72000, 'F'),
(8,  'Henry Brown',      'Sales',       72000, 'M'),  -- 3-way tie
(9,  'Iris Johnson',     'Sales',       72000, 'F'),  -- 3-way tie
(10, 'Jack Wilson',      'Sales',       65000, 'M'),
(11, 'Karen Davis',      'Sales',       65000, 'F'),  -- tie with Jack
(12, 'Leo Taylor',       'Sales',       58000, 'M'),
(13, 'Maya Anderson',    'HR',          68000, 'F'),
(14, 'Nathan Thomas',    'HR',          68000, 'M'),  -- tie with Maya
(15, 'Olivia Jackson',   'HR',          62000, 'F'),
(16, 'Paul Harris',      'HR',          62000, 'M'),  -- tie with Olivia
(17, 'Quinn Martin',     'HR',          55000, 'F'),
(18, 'Ryan Garcia',      'HR',          55000, 'M'),  -- tie with Quinn
(19, 'Sara Robinson',    'Finance',     85000, 'F'),
(20, 'Tom Clark',        'Finance',     78000, 'M'),
(21, 'Uma Lewis',        'Finance',     78000, 'F'),  -- tie with Tom
(22, 'Victor Hall',      'Finance',     71000, 'M'),
(23, 'Wendy Allen',      'Finance',     71000, 'F'),  -- tie with Victor
(24, 'Xavier Young',     'Finance',     64000, 'M'),
(25, 'Yara King',        'Marketing',   69000, 'F'),
(26, 'Zack Wright',      'Marketing',   69000, 'M'),  -- tie with Yara
(27, 'Amy Scott',        'Marketing',   61000, 'F'),
(28, 'Brian Green',      'Marketing',   61000, 'M'),  -- tie with Amy
(29, 'Chloe Adams',      'Marketing',   52000, 'F'),
(30, 'Derek Nelson',     'Marketing',   38000, 'M');


-- rank

select * from employees;

select name,salary,
rank() over (order by salary desc) as RankNumber,
dense_rank() over (order by salary desc) as DenseRank ,
row_number() over (order by salary desc) as RowNumber
from employees;

with rank_emp as(
select name,salary,
rank() over (order by salary desc) as RankNumber,
dense_rank() over (order by salary desc) as DenseRank ,
row_number() over (order by salary desc) as RowNumber
from employees) 
select * from rank_emp where DenseRank<=3;

SELECT *
FROM (
    SELECT
        name,
        salary,
        RANK() OVER (ORDER BY salary DESC) AS RankNumber,
        DENSE_RANK() OVER (ORDER BY salary DESC) AS DenseRank,
        ROW_NUMBER() OVER (ORDER BY salary DESC) AS RowNumber
    FROM employees
) AS ranked_employees
WHERE DenseRank <= 3;

-- partition by
select 
name, 
salary,
department,
rank() over(partition by department order by salary desc) as RankNumber,
Dense_rank() over(partition by department order by salary desc) as DenseRank,
row_number() over(partition by department order by salary desc) as RowNumber
from employees;

-- named window
select name, salary, 
rank() over w as RankNumber,
dense_rank() over w as DenseRank, 
row_number() over w as RowNumber 
from employees 
window w as (partition by department order by salary desc);

select name, salary, 
rank() over w as RankNumber,
dense_rank() over w as DenseRank, 
row_number() over w as RowNumber,
sum(salary) over w2 as SumSalary
from employees 
window w as (partition by department order by salary desc),w2 as (partition by department);

-- lead: look ahead, lag:look back frame: row window

select name, salary, lead(salary) over (order by  salary) as NextSalary from employees;

select name, salary, lead(salary) over (order by  salary) as NextSalary, lead(salary) over (order by  salary) - salary as GapSalary from employees;

select name, salary, lag(salary) over (order by  salary) as PrevSalary from employees;
-- step
select name, salary, lag(salary,2) over (order by  salary) as PrevSalary from employees; -- starts from 2 row 
-- default value
select name, salary, lag(salary,2,0) over (order by  salary) as PrevSalary from employees; -- starts from 2 row and sets default value to 0

select name, salary, lag(salary) over (order by  salary) as NextSalary,salary - lag(salary) over (order by  salary) as IncrSalary from employees;

-- running total

use project_2_upgrad;

select programmer_name, salary,
sum(salary) over(order by salary rows between unbounded preceding and current row) as RunningTotal
from programmers;

-- rows [for/to count exact row number]  vs range [1-10]
-- 3 row moving average
select programmer_name, salary,
avg(salary) over(order by salary rows between 1 preceding and 1 following) as MovingAverage
from programmers;

-- 3 row moving sum
select programmer_name, salary,
sum(salary) over(order by salary rows between 1 preceding and 1 following) as MovingTotal
from programmers;

select 
programmer_name,
software_name, 
software_cost*sold as revenue,
sum(software_cost*sold) over (order by software_cost*sold rows between unbounded preceding and current row) as revenue_total 
from software;

select
course,
course_fee,
institute,
lead(course_fee,1,0) over (partition by institute order by course_fee) as lead_cf
from studies;

select
software_name,
developed_in,
software_cost,
lag(software_cost) over (partition by developed_in order by software_cost) as prev_lang_cost 
from software;

SELECT Programmer_Name, Salary,MIN(Salary) OVER (ORDER BY Salary ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS Min_In_Window, MAX(Salary) OVER (ORDER BY Salary ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) AS Max_In_Window FROM programmers;

SELECT Programmer_Name, Software_Cost,  
LAG(Software_Cost) OVER (ORDER BY Software_Cost) AS Prev_Cost,   
LEAD(Software_Cost) OVER (ORDER BY Software_Cost) AS Next_Cost, 
AVG(Software_Cost)  OVER (ORDER BY Software_Cost ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS Local_Avg
from software;

select programmer_name,doj,salary, min(salary) over (order by doj rows between 1 preceding and current row) as min_sal from programmers;

select programmer_name, salary, max(salary) over (order by salary rows between 2 preceding and current row) as rolling_max from programmers;

select programmer_name, salary, sum(salary) over (rows between unbounded preceding and unbounded following) as grand_total from programmers;

select programmer_name, doj, salary, count(*) over (rows between unbounded preceding and current row) as running_count from programmers;

select programmer_name, primary_language, salary, sum(salary) over (partition by primary_language order by salary rows between unbounded preceding and current row) as cummulative_total from programmers;

select programmer_name, salary, round(salary*100.00/sum(salary) over (partition by primary_language rows between unbounded preceding and unbounded following),2) as pct_of_group from programmers;

select programmer_name, development_cost, software_name, software_cost, sum(development_cost) over (order by software_cost rows between 3 preceding and current row) as rolling_dev_cost from software;

select programmer_name, salary, sum(salary) over (order by salary range between unbounded preceding and current row) as range_cum from programmers;