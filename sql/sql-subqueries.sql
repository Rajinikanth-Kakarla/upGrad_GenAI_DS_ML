-- subQueries: query in query
use project_2_upgrad;
select avg(salary) from programmers;
select programmer_name, salary from programmers where salary < (select avg(salary) from programmers);
select programmer_name, salary from programmers where salary > (select avg(salary) from programmers);
select programmer_name from programmers where programmer_name in (select programmer_name from software where software_name is not null);
select programmer_name from programmers where programmer_name in (select programmer_name from studies where lower(institute) in ('mit','standford'));

select programmer_name from programmers where salary= (select distinct salary from programmers order by salary desc limit 1 offset 1);
select distinct salary from programmers order by salary desc limit 1 offset 1;

select programmer_name from studies where course_fee = (select max(course_fee) as exp_course from studies);

select programmer_name from software where development_cost = (select max(development_cost) from software); 

