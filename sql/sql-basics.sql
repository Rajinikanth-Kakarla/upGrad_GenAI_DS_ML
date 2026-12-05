-- ============================================
-- 1. CREATE DATABASE
-- Creates a new database named "school"
-- ============================================
CREATE DATABASE school;

-- ============================================
-- 2. SELECT DATABASE
-- Makes "school" the active database
-- ============================================
USE school;

-- ============================================
-- 3. CREATE TABLE
-- Creates the EMPLOYEES table
-- PRIMARY KEY = unique identifier for each employee
-- NOT NULL = column cannot contain empty/NULL values
-- DECIMAL(10,2) = maximum 10 digits, with 2 digits after decimal
-- ============================================
CREATE TABLE EMPLOYEES (
    EMP_ID INT PRIMARY KEY,
    FIRST_NAME VARCHAR(50) NOT NULL,
    LAST_NAME VARCHAR(50) NOT NULL,
    DEPARTMENT VARCHAR(20) NOT NULL,
    SALARY DECIMAL(10,2)
);

-- ============================================
-- 4. VIEW TABLE DATA
-- * means select all columns
-- Displays all rows and columns from EMPLOYEES
-- ============================================
SELECT * FROM EMPLOYEES;

-- ============================================
-- 5. ADD A NEW COLUMN
-- ALTER TABLE is used to change the table structure
-- Adds EMAIL column to the existing table
-- ============================================
ALTER TABLE EMPLOYEES ADD COLUMN EMAIL VARCHAR(100);

-- ============================================
-- 6. DROP A COLUMN
-- Removes the EMAIL column from the table
-- ============================================
ALTER TABLE EMPLOYEES DROP COLUMN EMAIL;

-- ============================================
-- 7. RENAME A COLUMN
-- Changes FIRST_NAME column name to F_NAME
-- ============================================
ALTER TABLE EMPLOYEES RENAME COLUMN FIRST_NAME TO F_NAME;

-- Changes LAST_NAME column name to L_NAME
ALTER TABLE EMPLOYEES RENAME COLUMN LAST_NAME TO L_NAME;

-- ============================================
-- 8. MODIFY COLUMN DATA TYPE
-- Changes SALARY data type from DECIMAL to FLOAT
-- ============================================
ALTER TABLE EMPLOYEES MODIFY COLUMN SALARY FLOAT;

-- ============================================
-- 9. ADD CHECK CONSTRAINT
-- Ensures that SALARY must always be greater than 0
-- ============================================
ALTER TABLE EMPLOYEES ADD CONSTRAINT CHECK (SALARY > 0);

-- ============================================
-- 10. INSERT A SINGLE ROW
-- Adds one employee record into EMPLOYEES table
-- ============================================
INSERT INTO EMPLOYEES (EMP_ID, F_NAME, L_NAME, DEPARTMENT, SALARY) VALUES (1, 'RAJINIKANTH', 'KAKARLA', 'PM', 100000);

-- ============================================
-- 11. INSERT MULTIPLE ROWS
-- Adds multiple employee records using one INSERT statement
-- ============================================
INSERT INTO EMPLOYEES (EMP_ID, F_NAME, L_NAME, DEPARTMENT, SALARY)
VALUES
(2, 'PAVAN', 'KALYAN', 'ML', 100000),
(3, 'CHARAN', 'K', 'QTM', 90000);

-- ====================================
-- Adds another single employee record
-- ====================================
INSERT INTO EMPLOYEES (EMP_ID, F_NAME, L_NAME, DEPARTMENT, SALARY) VALUES (4, 'ROCKY', 'K', 'PM', 10000);

-- ============================================
-- 12. SELECT SPECIFIC COLUMNS
-- Displays only F_NAME and L_NAME columns
-- ============================================
SELECT F_NAME, L_NAME FROM EMPLOYEES;

-- ============================================
-- 13. WHERE CLAUSE
-- Filters records and displays only employees
-- whose department is PM
-- ============================================
SELECT * FROM EMPLOYEES WHERE DEPARTMENT = 'PM';

-- ============================================
-- 14. AND OPERATOR
-- Both conditions must be TRUE
-- Displays PM employees whose salary is less than 50000
-- ============================================
SELECT * FROM EMPLOYEES WHERE DEPARTMENT = 'PM' AND SALARY < 50000;

-- ============================================
-- 15. ALIAS USING AS
-- AS gives a temporary name (alias) to a column
-- Here DEPARTMENT will appear as DEPT in the result
-- It does NOT permanently rename the original column
-- ============================================
SELECT DEPARTMENT AS DEPT FROM EMPLOYEES;

-- ============================================
-- UPDATE
-- Updates the salary of the employee whose EMP_ID is 4
-- SET specifies the new value
-- WHERE specifies which employee record should be updated
-- ===========================================
UPDATE EMPLOYEES SET SALARY = 50000 WHERE EMP_ID = 4;

-- ========================================
-- Increase salary of ALL employees by 25%
-- New Salary = Current Salary + (Current Salary × 25/100)
-- Turn OFF Safe Update Mode
-- Turn ON Safe Update Mode
-- ========================================
SET SQL_SAFE_UPDATES = 0;
UPDATE EMPLOYEES SET SALARY = SALARY * 1.25;
SET SQL_SAFE_UPDATES = 1;

-- =======================================
-- DELETE removes a row from the table
-- WHERE specifies exactly which row to delete
-- =======================================
DELETE FROM EMPLOYEES WHERE EMP_ID = 4;

SET SQL_SAFE_UPDATES = 0;
DELETE FROM EMPLOYEES WHERE DEPARTMENT = 'QTM';
SET SQL_SAFE_UPDATES = 1;

-- ======================================
-- Removes ALL records from the EMPLOYEES table
-- The table structure and columns still remain
-- =====================================
TRUNCATE TABLE EMPLOYEES;

-- ======================================
--  To Add Column using ALTER+ADD
--  DEFAULT: To add default value in place of null
-- ======================================
ALTER TABLE EMPLOYEES ADD COLUMN PHONE INT(10);
ALTER TABLE EMPLOYEES ADD COLUMN STATUS VARCHAR(10) DEFAULT('ACTIVE');
ALTER TABLE EMPLOYEES ADD COLUMN GENDER CHAR(1) DEFAULT('M');

-- ===========================================
-- To Drop certian column we use ALTER+DROP
-- ===========================================
ALTER TABLE EMPLOYEES DROP COLUMN PHONE;


