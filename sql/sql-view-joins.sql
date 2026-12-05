-- Views
use school;

select * from employees;

create view view_total as
select * from employees;

select * from view_total;

drop view view_total;

use project_2_upgrad;

create view softwares_developed as
select distinct p.programmer_name,s.software_name from programmers p inner join software s on p.programmer_name = s.programmer_name;

select * from softwares_developed;

create or replace view software_created as
select distinct p.programmer_name,s.software_name from programmers p inner join software s on p.programmer_name = s.programmer_name;

select * from software_created;

create view high_paid as
select distinct p.programmer_name,c.course,c.course_fee from programmers p inner join  studies c on p.programmer_name = c.programmer_name where course_fee > 5000;

select * from high_paid;



CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT
);

INSERT INTO Employee (emp_id, emp_name, manager_id) VALUES
(1, 'John', NULL),
(2, 'Alice', 1),
(3, 'Bob', 1),
(4, 'Charlie', 2),
(5, 'David', 2),
(6, 'Eva', 3);

SELECT
    E.emp_id,
    E.emp_name AS Employee,
    M.emp_name AS Manager
FROM Employee E
LEFT JOIN Employee M
ON E.manager_id = M.emp_id;


