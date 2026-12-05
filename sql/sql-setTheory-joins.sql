/*
SET
Set Operators in SQL are used to combine, compare or filter data by performing operations 
between two or more sets, enabling deeper and more flexible analysis

JOINS
SQL Joins are operations used to combine rows from two or more tables based on a related column between them.
They allow you to piece together normalized data that has been split into different tables to maintain database 
structure and reduce redundancy.
*/

Create Database Operations;
USE Operations;

-- Create Table A (2023 Customers)
CREATE TABLE customers_2023 (
    id   INT          NOT NULL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100)
);

-- Create Table B (2024 Customers)
CREATE TABLE customers_2024 (
    id   INT          NOT NULL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100)
);

-- Insert into Table A
INSERT INTO customers_2023 (id, name, city) VALUES
(1, 'Alice', 'Delhi'),
(2, 'Bob',   'Mumbai'),
(3, 'Carol', 'Chennai');

-- Insert into Table B
INSERT INTO customers_2024 (id, name, city) VALUES
(2, 'Bob',   'Mumbai'),
(3, 'Carol', 'Chennai'),
(4, 'Dave',  'Pune');

SELECT * FROM customers_2024;

-- Create departments table first (referenced by employees)

USE Operations;
CREATE TABLE departments (
    dept_id   INT          NOT NULL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location  VARCHAR(100)
);

-- Create employees table
CREATE TABLE employees (
    emp_id  INT          NOT NULL PRIMARY KEY,
    name    VARCHAR(100) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Insert departments
INSERT INTO departments (dept_id, dept_name, location) VALUES
(10, 'Engineering', 'Hyderabad'),
(20, 'Marketing',   'Mumbai'),
(40, 'HR',          'Delhi'),
(30, 'Unknown', NULL);

-- Insert employees
INSERT INTO employees (emp_id, name, dept_id) VALUES
(1, 'Alice', 10),
(2, 'Bob',   20),
(3, 'Carol', 30),
(4, 'Dave',  NULL);

SELECT * FROM employees;

-- SET OPERATIONS

SELECT ID, NAME, CITY FROM CUSTOMERS_2023
UNION
SELECT ID, NAME, CITY FROM CUSTOMERS_2024;

SELECT ID, NAME, CITY FROM CUSTOMERS_2023
UNION ALL
SELECT ID, NAME, CITY FROM CUSTOMERS_2024;

SELECT ID, NAME, CITY FROM CUSTOMERS_2023
INTERSECT ALL
SELECT ID, NAME, CITY FROM CUSTOMERS_2024;

SELECT ID, NAME, CITY FROM CUSTOMERS_2023
INTERSECT
SELECT ID, NAME, CITY FROM CUSTOMERS_2024;

SELECT ID, NAME, CITY FROM CUSTOMERS_2023
INTERSECT DISTINCT
SELECT ID, NAME, CITY FROM CUSTOMERS_2024;

SELECT ID, NAME, CITY FROM CUSTOMERS_2023
EXCEPT
SELECT ID, NAME, CITY FROM CUSTOMERS_2024;

-- JOINS
SELECT E.NAME,D.DEPT_ID,D.DEPT_NAME 
FROM EMPLOYEES E
INNER JOIN
DEPARTMENTS D
ON 
E.DEPT_ID = D.DEPT_ID;

SELECT E.NAME,D.DEPT_ID,D.DEPT_NAME 
FROM EMPLOYEES E
LEFT JOIN
DEPARTMENTS D
ON 
E.DEPT_ID = D.DEPT_ID;

SELECT * FROM EMPLOYEES;

SELECT E.NAME,D.DEPT_ID,D.DEPT_NAME, D.LOCATION 
FROM EMPLOYEES E
RIGHT JOIN
DEPARTMENTS D
ON 
E.DEPT_ID = D.DEPT_ID;

/*
SELECT E.NAME,D.DEPT_ID,D.DEPT_NAME 
FROM EMPLOYEES E
FULL OUTER JOIN / FULL JOIN
DEPARTMENTS D
ON 
E.DEPT_ID = D.DEPT_ID;*/

SELECT E.NAME,D.DEPT_ID,D.DEPT_NAME, D.LOCATION 
FROM EMPLOYEES E
RIGHT JOIN
DEPARTMENTS D
ON 
E.DEPT_ID = D.DEPT_ID

UNION ALL

SELECT E.NAME,D.DEPT_ID,D.DEPT_NAME, D.LOCATION 
FROM EMPLOYEES E
LEFT JOIN
DEPARTMENTS D
ON 
E.DEPT_ID = D.DEPT_ID;

select e.name, d.dept_name from departments d cross join employees e;
