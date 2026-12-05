-- udf: created by users to reuse and reduce redundency

use project_2_upgrad;

select programmer_name, salary, get_salary_band(salary) from programmers;

select software_name, calculate_profit(software_cost,sold,development_cost) as profit from software;

select course, get_course_fee(programmer_name) as course_fee from studies;

SELECT Programmer_Name, DOJ, get_experience(DOJ) AS Experience_Years FROM programmers;

SELECT Programmer_Name, get_experience_level(DOJ) AS Level, get_salary_band(Salary) AS Salary_Category FROM programmers;

SELECT programmer_summary(Programmer_Name, Primary_Language) FROM programmers;

