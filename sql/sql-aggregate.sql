-- Aggregate functions
-- aggregate function: perform a calculation on a set of values across multiple rows and return a single summarized value.

use school;

SELECT COUNT(*) as no_of_emp FROM EMPLOYEES;
select sum(salary) as total_salary from employees;
select avg(salary) as average_salary from employees;
select max(salary) as high_salary from employees;

select * from employees;

select department, count(*) as count_dpt
from employees
group by department;

select department, avg(salary) as avg_salary_dept
from employees
group by department;

select department, max(salary) as max_salary_dept
from employees
group by department;

select department, min(salary) as min_salary_dept
from employees
group by department;

select department, sum(salary) as dept_total_salary
from employees
group by department;

-- multiple column sort
select f_name, department, salary
from employees
order by f_name, department, salary desc;

select department, avg(salary) as avg_salary
from employees
group by department
having avg(salary)>60000;

select department, avg(salary) as avg_salary
from employees
where department != 'qtm'
group by department
having avg(salary)>60000;

use project_2_upgrad;

SELECT NOW() AS right_now, CURDATE() AS today, CURTIME() AS current_time;

SELECT Programmer_Name,
YEAR(DOB) AS birth_year,
MONTHNAME(DOB) AS birth_month,
DAY(DOB) AS birth_day
FROM programmers;

SELECT Programmer_Name, DOB
FROM programmers
WHERE MONTH(DOB) = 11;

SELECT Programmer_Name,
DOJ,
DAYNAME(DOJ) AS joined_on
FROM programmers;

SELECT Programmer_Name,
EXTRACT(YEAR FROM DOB) AS birth_year,
EXTRACT(MONTH FROM DOB) AS birth_month
FROM programmers;

SELECT Programmer_Name,
DOB,
DOJ,
DATEDIFF(DOJ, DOB) AS days_before_hired
FROM programmers;

SELECT Programmer_Name,
DOB,
TIMESTAMPDIFF(YEAR, DOB, CURDATE()) AS age_years
FROM programmers
ORDER BY age_years;

SELECT Programmer_Name,
DOJ,
DATE_ADD(DOJ, INTERVAL 100 DAY) AS day_100
FROM programmers;

SELECT Programmer_Name, DOJ
FROM programmers
WHERE DATEDIFF(CURDATE(), DOJ) > 30 * 365;

SELECT Programmer_Name,
DATE_FORMAT(DOB, '%D %M %Y') AS dob_formatted,
DATE_FORMAT(DOJ, '%d/%m/%Y') AS doj_formatted
FROM programmers;

SELECT Programmer_Name,
DATE_FORMAT(DOB, '%d-%m-%Y') AS dob_india
FROM programmers;

SELECT Programmer_Name,
DATE_FORMAT(DOB, '%m/%d/%Y') AS dob_us
FROM programmers;

SELECT Programmer_Name,
DATE_FORMAT(DOB, '%W, %D %M') AS birthday_display
FROM programmers;

SELECT Programmer_Name,
DOB,
TIMESTAMPDIFF(YEAR, DOB, CURDATE()) AS Age
FROM programmers
ORDER BY Age DESC;

SELECT Programmer_Name,
DOJ,
TIMESTAMPDIFF(YEAR, DOJ, CURDATE()) AS Years_of_Service
FROM programmers
ORDER BY Years_of_Service DESC;

SELECT Programmer_Name,
DOB,
DOJ,
TIMESTAMPDIFF(YEAR, DOB, DOJ) AS Age_At_Joining
FROM programmers;

SELECT Programmer_Name,
TIMESTAMPDIFF(YEAR, DOB, DOJ) AS Age_At_Joining
FROM programmers
ORDER BY Age_At_Joining ASC
LIMIT 3;





