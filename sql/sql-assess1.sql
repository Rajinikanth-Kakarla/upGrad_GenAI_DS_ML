-- views assessment
-- Create Database
CREATE DATABASE company_db;
USE company_db;

-- Create EMP Table
CREATE TABLE EMP (
    EID INT PRIMARY KEY,
    NAME VARCHAR(100),
    ADDR1 VARCHAR(100),
    ADDR2 VARCHAR(100),
    CITY VARCHAR(50),
    PHONE VARCHAR(15),
    EMAIL VARCHAR(100),
    DOB DATE,
    DOJ DATE
);

-- Create EMP_SAL Table
CREATE TABLE EMP_SAL (
    EID INT,
    DEPT VARCHAR(50),
    DESI VARCHAR(50),
    SALARY DECIMAL(10,2),
    FOREIGN KEY (EID) REFERENCES EMP(EID)
);

INSERT INTO EMP
(EID, NAME, ADDR1, ADDR2, CITY, PHONE, EMAIL, DOB, DOJ)
VALUES
(101,'Rahul Sharma','H.No 12','Ameerpet','Hyderabad','9876543210','rahul@gmail.com','1998-05-12','2022-06-15'),

(102,'Priya Reddy','Flat 204','Kukatpally','Hyderabad','9876543211','priya@gmail.com','1999-07-21','2021-08-10'),

(103,'Amit Kumar','Plot 45','Madhapur','Hyderabad','9876543212','amit@gmail.com','1997-03-18','2020-01-20'),

(104,'Sneha Patel','Street 8','Gachibowli','Hyderabad','9876543213','sneha@gmail.com','2000-11-30','2023-02-14'),

(105,'Vikram Singh','H.No 56','Banjara Hills','Hyderabad','9876543214','vikram@gmail.com','1996-09-25','2019-09-05'),

(106,'Neha Gupta','Flat 502','Miyapur','Hyderabad','9876543215','neha@gmail.com','1998-01-11','2021-11-01'),

(107,'Arjun Rao','Plot 78','LB Nagar','Hyderabad','9876543216','arjun@gmail.com','1995-12-15','2018-05-22'),

(108,'Kiran Das','Street 2','Secunderabad','Hyderabad','9876543217','kiran@gmail.com','1999-08-19','2022-12-01');

INSERT INTO EMP_SAL
(EID, DEPT, DESI, SALARY)
VALUES
(101,'IT','Software Engineer',55000),

(102,'HR','HR Executive',40000),

(103,'IT','Senior Developer',75000),

(104,'Finance','Accountant',50000),

(105,'Sales','Sales Manager',68000),

(106,'IT','Data Analyst',60000),

(107,'Admin','Administrator',45000),

(108,'IT','Database Administrator',70000);

-- answers

select * from emp;
select * from emp_sal;

create view view_emp1 as
select eid,name,city from emp;

select * from view_emp1;

create view view_emp_sal1 as
select eid,dept,desi,salary from emp_sal;

select * from view_emp_sal1;

create view view_emp2 as
select name,phone,email from emp;

select * from view_emp2;

create view view_emp3 as
select eid,name,city from emp where city = 'delhi';
drop view view_emp3;
select * from view_emp3;

create view view_join1 as
select e.name,s.dept,s.desi,s.salary from emp e right join emp_sal s on e.eid =s.eid;

create view view_join2 as
select e.name,s.dept,s.desi,s.salary from emp e left join emp_sal s on e.eid =s.eid;

select * from view_join2;
select * from view_join1;

select * from view_join1 where salary > 50000;
-- select * from view_join1 where salary > 250000;

select * from view_join1 where dept = 'HR';

select name,dept,desi from view_join1;

create view doj_before_22 as
select name, doj from emp where year(doj) = 2022;

select * from doj_before_22;

CREATE VIEW VW_DEPT_AVG_SALARY AS
SELECT
    DEPT,
    AVG(SALARY) AS AVG_SALARY
FROM EMP_SAL
GROUP BY DEPT;

select * from vw_dept_avg_salary;
