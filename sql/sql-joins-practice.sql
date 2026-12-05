use project_2_upgrad;
select * from programmers;
select * from software;
select * from studies;

select distinct p.programmer_name,s.software_name from programmers p inner join software s on p.programmer_name = s.programmer_name;
select distinct p.programmer_name,s.course from programmers p inner join studies s on p.programmer_name = s.programmer_name;
select distinct p.programmer_name,s.course_fee from programmers p inner join studies s on p.programmer_name = s.programmer_name;
select distinct s.software_name,c.institute from software s inner join studies c on s.programmer_name = c.programmer_name;
select distinct p.programmer_name,s.course from programmers p left join studies s on p.programmer_name = s.programmer_name;
select distinct p.programmer_name,s.software_name from programmers p left join software s on p.programmer_name = s.programmer_name;
select distinct c.institute, s.software_name from studies c inner join software s on c.programmer_name = s.programmer_name; 
select distinct p.programmer_name, p.primary_language, s.software_name from programmers p inner join  software s on p.programmer_name = s.programmer_name AND p.primary_language = s.developed_in;
select distinct p.programmer_name,c.course,c.course_fee from programmers p inner join  studies c on p.programmer_name = c.programmer_name where course_fee > 5000;
select distinct s.software_name,c.institute from software s inner join studies c on s.programmer_name = c.programmer_name where institute = 'MIT';

select count(programmer_name) from programmers;
select count(programmer_name) from studies;
select count(distinct programmer_name) from software;

use project;
select * from department;
select * from employee;
select * from job;
select * from location;







