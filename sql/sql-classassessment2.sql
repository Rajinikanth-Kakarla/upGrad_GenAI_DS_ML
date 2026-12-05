create database class2;
use class2;
CREATE TABLE LOCATION (
    Location_ID INT PRIMARY KEY,
    City VARCHAR(50)
);
INSERT INTO LOCATION VALUES
(122,'New York'),
(123,'Dallas'),
(124,'Chicago'),
(167,'Boston');
CREATE TABLE DEPARTMENT (
    Department_Id INT PRIMARY KEY,
    Name VARCHAR(50),
    Location_Id INT,
    FOREIGN KEY (Location_Id) REFERENCES LOCATION(Location_ID)
);
INSERT INTO DEPARTMENT VALUES
(10,'Accounting',122),
(20,'Sales',124),
(30,'Research',123),
(40,'Operations',167);
CREATE TABLE JOB (
    Job_ID INT PRIMARY KEY,
    Designation VARCHAR(50)
);
INSERT INTO JOB VALUES
(667,'Clerk'),
(668,'Staff'),
(669,'Analyst'),
(670,'Sales Person'),
(671,'Manager'),
(672,'President');
CREATE TABLE EMPLOYEE (
    Emp_Id INT PRIMARY KEY,
    Last_Name VARCHAR(50),
    First_Name VARCHAR(50),
    Mid CHAR(1),
    Job_Id INT,
    Hire_Date DATE,
    Salary DECIMAL(10,2),
    Comm DECIMAL(10,2),
    Dept_Id INT,
    FOREIGN KEY (Job_Id) REFERENCES JOB(Job_ID),
    FOREIGN KEY (Dept_Id) REFERENCES DEPARTMENT(Department_Id)
);
INSERT INTO EMPLOYEE VALUES
(7369,'Smith','John','Q','667','1984-12-17',800,NULL,20),
(7499,'Allen','Kevin','J','670','1985-02-20',1600,300,30),
(755,'Doyle','Jean','K','671','1985-04-04',2850,NULL,30),
(756,'Dennis','Lynn','S','671','1985-05-15',2750,NULL,30),
(757,'Baker','Leslie','D','671','1985-06-10',2200,NULL,40),
(7521,'Wark','Cynthia','D','670','1985-02-22',1250,50,30);

-- ------------------------------------------------------
select * from employee;
select * from job;
select * from department;
select * from location;

select first_name,last_name,salary,comm from employee;
select emp_id as id_of_employee, last_name as name_of_employee, dept_id as dep_id from employee;

select * from employee where last_name='smith';
select * from employee where dept_id=20;
select * from employee where salary between 2000 and 3000;
select * from employee where dept_id in (10,20);
select * from employee where dept_id not in (10,30);
select * from employee where first_name like 'l%';
select * from employee where first_name like 'l%e';
select * from employee where first_name like 'j___';
select * from employee where dept_id=30 and salary>2500;
select * from employee where comm is null;

select emp_id, last_name from employee order by emp_id asc;
select emp_id, concat(first_name,' ',last_name) as name from employee order by salary desc;
select * from employee order by last_name asc;
select * from employee order by last_name asc, dept_id desc;

select dept_id, max(salary), min(salary), avg(salary) from employee group by dept_id;
select job_id, max(salary), min(salary), avg(salary) from employee group by job_id;
select month(hire_date) as month, count(*) as total_employees from employee group by month(hire_date) order by month(hire_date);
select year(hire_date) as year, month(hire_date) as month, count(*) as total_employees from employee group by year(hire_date), month(hire_date) order by year(hire_date), month(hire_date);
select dept_id from employee group by dept_id having count(*)>=4;
select count(*) as total_employees from employee where month(hire_date)=2;
select count(*) as total_employees from employee where month(hire_date) in (5,6);
select count(*) as total_employees from employee where year(hire_date)=1985;
select month(hire_date) as month, count(*) as total_employees from employee where year(hire_date)=1985 group by month(hire_date) order by month(hire_date);
select count(*) as total_employees from employee where month(hire_date)=4 and year(hire_date)=1985;
select dept_id from employee where month(hire_date)=4 and year(hire_date)=1985 group by dept_id having count(*)>=3;

select e.*, d.name as department_name from employee e join department d on e.dept_id=d.department_id;
select e.*, j.designation from employee e join job j on e.job_id=j.job_id;
select e.*, d.name as department_name, l.city from employee e join department d on e.dept_id=d.department_id join location l on d.location_id=l.location_id;
select d.name as department_name, count(e.emp_id) as total_employees from department d left join employee e on d.department_id=e.dept_id group by d.department_id,d.name;
select count(e.emp_id) as total_employees from employee e join department d on e.dept_id=d.department_id where d.name='sales';
select d.name as department_name, count(e.emp_id) as total_employees from department d join employee e on d.department_id=e.dept_id group by d.department_id,d.name having count(e.emp_id)>=3 order by d.name;
select count(e.emp_id) as total_employees from employee e join department d on e.dept_id=d.department_id join location l on d.location_id=l.location_id where l.city='dallas';
select e.* from employee e join department d on e.dept_id=d.department_id where d.name in ('sales','operations');

select emp_id, first_name, last_name, salary, case when salary<1000 then 'grade c' when salary between 1000 and 1999 then 'grade b' when salary between 2000 and 2999 then 'grade a' else 'grade s' end as grade from employee;
select case when salary<1000 then 'grade c' when salary between 1000 and 1999 then 'grade b' when salary between 2000 and 2999 then 'grade a' else 'grade s' end as grade, count(*) as total_employees from employee group by grade;
select case when salary between 2000 and 5000 then '2000-5000' else 'other' end as salary_grade, count(*) as total_employees from employee group by salary_grade;

select * from employee where salary=(select max(salary) from employee);
select * from employee where dept_id=(select department_id from department where name='sales');
select * from employee where job_id=(select job_id from job where designation='clerk');
select * from employee where dept_id in (select department_id from department where location_id=(select location_id from location where city='boston'));
select count(*) from employee where dept_id=(select department_id from department where name='sales');
update employee set salary=salary*1.10 where job_id=(select job_id from job where designation='clerk');
select * from employee where salary=(select max(salary) from employee where salary<(select max(salary) from employee));
select * from employee where salary>(select max(salary) from employee where dept_id=30);
select * from department where department_id not in (select distinct dept_id from employee);
select * from employee e where salary>(select avg(salary) from employee where dept_id=e.dept_id);


