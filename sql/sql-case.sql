-- case stmt
/*
case
	when condition1 then result1
    when condition2 then result2
    else result
end;
*/

create database CaseStatement;
use CaseStatement;

CREATE TABLE students ( student_id INT AUTO_INCREMENT PRIMARY KEY, student_name VARCHAR(100), marks INT );
INSERT INTO students (student_name, marks) VALUES ('Alice', 85), ('Bob', 92), ('Charlie', 76), ('David', 64), ('Eve', 58), ('Frank', 47), ('Grace', 73), ('Hank', 82), ('Ivy', 95), ('Jack', 66);

select * from students;

-- searched case
select student_id, student_name, marks,
case 
	when marks>=80 then 'gradeA'
    when marks<80 then 'gradeB'
    when marks<60 then 'gradeC'
    when marks<40 then 'gradeD'
    when marks<33 then 'gradeE'
    else 'gradeF'
end as grades 
from students;

use project_2_upgrad;
select programmer_name,salary,
case
	when salary >= 16000 then 'high'
    when salary >= 12000 then 'mid'
    else 'low'
end as salary_band
from programmers;

select programmer_name, salary, 
case 
	when gender = 'm' then 'male'
    else 'female'
end as gender_label
from programmers;

select programmer_name, doj,
case 
	when year(current_date())-year(doj) >= 40 then 'vetran'
    when year(current_date())-year(doj) <= 30 then 'exprienced'
    else 'rookie'
end as experience_level
from programmers;

-- simple expression case
select * from software;

SELECT Software_Name, (Software_Cost * Sold - Development_Cost) AS Profit, CASE
 WHEN (Software_Cost * Sold - Development_Cost) > 500000 THEN 'Blockbuster' 
 WHEN (Software_Cost * Sold - Development_Cost) > 100000 THEN 'Hit' 
 ELSE 'Average' 
 END AS Performance 
 FROM software;
 
 select
sum(case when gender = 'm' then 1 else 0 end) as m_count,
sum(case when gender = 'f' then 1 else 0 end) as f_count
 from programmers;
 
 
 select * from programmers;
 
 -- order by case
 select programmer_name, salary from programmers order by 
 case 
	when salary >= 15000 then 1
	when salary > 10000 then 2
	else 3
 end;
 
 -- where case
 select programmer_name, primary_language,salary from programmers where case when primary_language = 'python' then salary > 14000 else salary > 15000 end;
 
 -- nested case
 select programmer_name, salary,
 case
	when salary >= 15000 then
		case 
			when gender = 'f' then 'high paid female'
            else 'high paid male'
		end
    else 'other' end as category
 from programmers
 
 
 