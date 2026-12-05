use project_2_upgrad;

select programmer_name,
year(dob) as birth_year,
monthname(dob) as birth_month,
day(dob) as birth_day
from programmers;

select programmer_name, dob from programmers where month(dob) =11;

select programmer_name, dob, dayname(dob) as joined_on from programmers;

select programmer_name, extract(year from dob) as birthyear, extract(month from dob) as birthmonth from programmers;

select programmer_name, dob, doj, datediff(doj,dob) as days_before_hired from programmers;

select programmer_name, dob, timestampdiff(year, dob, curdate()) as age_year from programmers;

select programmer_name, doj, date_add(doj,interval 100 day) as day_100 from programmers;

select programmer_name, doj from programmers where datediff(curdate(), doj) > 30 * 365;

select programmer_name, dob, timestampdiff(year,dob,curdate()) as age from programmers;

