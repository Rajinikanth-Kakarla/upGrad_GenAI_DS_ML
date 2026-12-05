use project_2_upgrad;

select * from programmers;

select programmer_name from programmers where month(dob) = month(doj);

select programmer_name from programmers where year(dob) = 1980;

select programmer_name from programmers where month(dob) = month(curdate());

select programmer_name from programmers where dayname(doj) = 'monday';

select programmer_name, timestampdiff(year,dob,curdate()) as age from programmers;

select programmer_name, timestampdiff(year,doj,curdate()) as experience from programmers;

select programmer_name from programmers where day(dob) = 01;

select programmer_name from programmers where month(doj) <= 06;

select programmer_name from programmers where (year(dob) % 400 = 0 or (year(dob) % 4 = 0 and year(dob) % 100 != 0));

select programmer_name from programmers where doj <= DATE_SUB(CURDATE(), interval 5 year);
