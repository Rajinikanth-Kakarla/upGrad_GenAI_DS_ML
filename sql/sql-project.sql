create database Project;

use Project;

create table Location (
	location_id int primary key,
    city varchar(50) not null
);

insert into location(location_id,city) values
(123,'Dallas'),
(122,'newyork'),
(124,'chicago'),
(167,'boston');

create table department(
	department_id int primary key,
    Name varchar(50),
    location_id int
);
insert into department(department_id,Name,Location_id) values
(10,'accounting',122),
(20,'sales',123),
(30,'research',124),
(40,'operation',167);

CREATE TABLE JOB (
    Job_ID INT PRIMARY KEY,
    Designation VARCHAR(50)
);

INSERT INTO JOB (Job_ID, Designation) VALUES
(667, 'Clerk'),
(668, 'Staff'),
(669, 'Analyst'),
(670, 'Sales Person'),
(671, 'Manager'),
(672, 'President');

CREATE TABLE EMPLOYEE (
    Emp_Id INT PRIMARY KEY,
    Last_Name VARCHAR(30),
    First_Name VARCHAR(30),
    Mid CHAR(1),
    Job_Id INT,
    Hire_Date DATE,
    Salary DECIMAL(10,2),
    Comm DECIMAL(10,2),
    Dept_Id INT,
    FOREIGN KEY (Job_Id) REFERENCES JOB(Job_ID)
);

INSERT INTO EMPLOYEE
(Emp_Id, Last_Name, First_Name, Mid, Job_Id, Hire_Date, Salary, Comm, Dept_Id)
VALUES
(7369, 'Smith', 'John', 'Q', 667, '1984-12-17', 800, NULL, 20),
(7499, 'Allen', 'Kevin', 'J', 670, '1985-02-20', 1600, 300, 30),
(755, 'Doyle', 'Jean', 'K', 671, '1985-04-04', 2850, NULL, 30),
(756, 'Dennis', 'Lynn', 'S', 671, '1985-05-15', 2750, NULL, 30),
(757, 'Baker', 'Leslie', 'D', 671, '1985-06-10', 2200, NULL, 40),
(7521, 'Wark', 'Cynthia', 'D', 670, '1985-02-22', 1250, 50, 30);

-- ---------------------------questions----------------------------------------

select * from employee;

select * from department;

select * from job;

select * from location;

select First_Name,Last_Name,Salary,comm from employee;

select Emp_Id as 'ID OF EMPLOYEES', Last_Name as 'Name of the Employee',Dept_Id as 'Dep Id' from employee;

select First_Name, Salary from employee;

select * from employee where Last_Name = 'Smith';

select * from employee where Dept_Id = 20;

select * from employee where Salary between 2000 and 3000;

select * from employee where Dept_id = 20 or Dept_id = 30;

select * from employee where Dept_id != 10 and Dept_id !=30;

select * from employee where First_Name LIKE 'L%';

select * from employee where First_Name Like 'L%E';

select * from employee where First_Name like 'j%' and length(First_Name = 4);

select * from employee where Dept_Id = 30 and Salary > 2500;

Select * from employee where Comm IS NULL;

select emp_id,last_name from employee order by emp_id asc;

select emp_id, first_name, last_name from employee order by salary desc;

select * from employee order by last_name asc;

select * from employee order by last_name asc, dept_id desc;


