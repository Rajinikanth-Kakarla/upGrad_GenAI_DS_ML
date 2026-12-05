use project_2_upgrad;
select * from programmers;
select * from software;
select * from studies;

-- answers

select programmer_name,dob from programmers;

select programmer_name from programmers where primary_language = 'python';

select programmer_name from programmers where year(doj) > 2000;

select programmer_name,salary from programmers where gender = 'f';

select programmer_name from programmers order by dob asc;

select programmer_name from programmers where secondary_language = 'java';

select programmer_name,salary from programmers where salary > 15000;

select programmer_name from programmers where primary_language = 'c++' and year(dob) < 1970;

select software_name from software where developed_in = 'java';

select course from studies where institute = 'mit';

select avg(salary) from programmers;

select count(*) from programmers where primary_language = 'python';

select max(salary) from programmers;

select sum(development_cost) from software;

select min(course_fee) from studies;

select sum(sold) from software;

select avg(course_fee) from studies where institute = 'columbia';

select count(*) from programmers where gender = 'm';

select sum(software_cost) from software where developed_in = 'r';

select max(development_cost) from software;

select primary_language,avg(salary) from programmers group by primary_language;

select programmer_name,count(*) from software group by programmer_name;

select gender,count(*) from programmers group by gender;

select institute,count(*) from studies group by institute;

select primary_language from programmers group by primary_language having avg(salary) > 15000;

select programmer_name,sum(sold) from software group by programmer_name;

select developed_in,count(*) from software group by developed_in;

select institute,avg(course_fee) from studies group by institute;

select programmer_name from software group by programmer_name having count(*) > 1;

select institute,count(*) from studies group by institute having count(*) > 2;

select p.programmer_name,s.software_name from programmers p inner join software s on p.programmer_name = s.programmer_name;

select p.programmer_name,s.institute from programmers p inner join studies s on p.programmer_name = s.programmer_name;

select p.programmer_name,s.course_fee from programmers p inner join studies s on p.programmer_name = s.programmer_name;

select s.software_name,st.institute from software s inner join studies st on s.programmer_name = st.programmer_name;

select p.programmer_name,s.course from programmers p left join studies s on p.programmer_name = s.programmer_name;

select p.programmer_name,s.software_name from programmers p left join software s on p.programmer_name = s.programmer_name;

select st.institute,s.software_name from studies st inner join software s on st.programmer_name = s.programmer_name;

select p.programmer_name,p.primary_language,s.software_name from programmers p inner join software s on p.programmer_name = s.programmer_name and p.primary_language = s.developed_in;

select p.programmer_name,s.course from programmers p inner join studies s on p.programmer_name = s.programmer_name where s.course_fee > 5000;

select s.software_name,st.institute from software s inner join studies st on s.programmer_name = st.programmer_name where st.institute = 'mit';

select programmer_name from software where software_cost = (select max(software_cost) from software);

select programmer_name from programmers where salary > (select avg(salary) from programmers);

select software_name from software where development_cost > (select avg(development_cost) from software);

select programmer_name from studies where institute in (select institute from studies group by institute having avg(course_fee) = (select max(avg_fee) from (select avg(course_fee) as avg_fee from studies group by institute) x));

select software_name from software where programmer_name in (select programmer_name from programmers where primary_language = 'python' or secondary_language = 'python');

select programmer_name from programmers where programmer_name not in (select programmer_name from software);

select institute from studies group by institute having count(*) = (select max(student_count) from (select count(*) as student_count from studies group by institute) x);

select programmer_name from programmers p where salary = (select max(salary) from programmers p2 where p2.primary_language = p.primary_language);

select software_name from software where programmer_name in (select programmer_name from studies where course_fee > 10000);

select p.programmer_name from programmers p inner join software s on p.programmer_name = s.programmer_name where p.secondary_language = s.developed_in;

select secondary_language from programmers group by secondary_language having count(*) > 1;

select programmer_name from programmers where dob = (select max(dob) from programmers);

select programmer_name from programmers where dob = (select min(dob) from programmers);

select programmer_name,doj from programmers where doj in (select doj from programmers group by doj having count(*) > 1);

select programmer_name from software where sold > (select avg(sold) from software);

select p.programmer_name from programmers p inner join software s on p.programmer_name = s.programmer_name where s.software_cost > p.salary;

select p.programmer_name from programmers p inner join software s on p.programmer_name = s.programmer_name where s.development_cost > p.salary;

select programmer_name,course from studies where course in (select course from studies group by course having count(*) > 1);

select programmer_name from software where sold < (select avg(sold) from software);

select programmer_name from software where software_cost < (select avg(course_fee) from studies);

select programmer_name from programmers where month(dob) = month(doj);

select count(*) from programmers where year(dob) between 1980 and 1989;

select programmer_name from programmers where month(dob) = month(curdate());

select programmer_name from programmers where weekday(doj) = 0;

select programmer_name,timestampdiff(year,dob,curdate()) as age from programmers;

select programmer_name,timestampdiff(year,doj,curdate()) as experience from programmers;

select programmer_name from programmers where day(dob) = 1;

select programmer_name from programmers where month(doj) between 1 and 6;

select programmer_name from programmers where mod(year(dob),4) = 0 and (mod(year(dob),100) <> 0 or mod(year(dob),400) = 0);

select programmer_name from programmers where doj >= date_sub(curdate(),interval 5 year);