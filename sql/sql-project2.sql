Create database project_2_upgrad;

use project_2_upgrad;

CREATE TABLE programmers (
Programmer_Name VARCHAR(100) PRIMARY KEY,
DOB DATE,
DOJ DATE,
GENDER CHAR(1),
Primary_Language VARCHAR(100),
Secondary_Language VARCHAR(100),
Salary DECIMAL(10, 2)
);

INSERT INTO programmers (Programmer_Name, DOB, DOJ, GENDER, Primary_Language,
Secondary_Language, Salary) VALUES
('Tony Stark', '1970-05-29', '1990-05-11', 'M', 'Python', 'JavaScript', 15000),
('Peter Parker', '2001-08-10', '2018-06-15', 'M', 'JavaScript', 'Python', 12000),
('Thomas Shelby', '1980-11-20', '1999-09-12', 'M', 'Python', 'R', 16000),
('John Wick', '1964-09-18', '1987-10-05', 'M', 'Java', 'C++', 18000),
('Bruce Wayne', '1933-02-19', '1950-06-11', 'M', 'C#', 'Java', 14000),
('Clark Kent', '1938-06-18', '1956-07-01', 'M', 'Java', 'Python', 13500),
('Diana Prince', '1919-08-19', '1945-07-01', 'F', 'Ruby', 'Python', 17500),
('Natasha Romanoff', '1984-11-22', '2000-05-30', 'F', 'Go', 'Rust', 14500),
('Steve Rogers', '1918-07-04', '1943-04-10', 'M', 'C++', 'C', 15500),
('Bruce Banner', '1969-12-18', '1989-07-20', 'M', 'Python', 'JavaScript', 14200),
('Wanda Maximoff', '1989-02-13', '2005-09-12', 'F', 'Swift', 'Kotlin', 14800),
('Stephen Strange', '1936-11-01', '1965-10-15', 'M', 'Fortran', 'Lisp', 15200),
('Thor Odinson', '1900-07-20', '2002-06-01', 'M', 'R', 'Julia', 16200);

CREATE TABLE studies (
Programmer_Name VARCHAR(100),
Institute VARCHAR(100),
Course VARCHAR(100),
Course_Fee DECIMAL(10, 2),
FOREIGN KEY (Programmer_Name) REFERENCES programmers(Programmer_Name)
);

INSERT INTO studies (Programmer_Name, Institute, Course, Course_Fee) VALUES
('Tony Stark', 'MIT', 'Computer Science', 4500),
('Peter Parker', 'Stanford', 'Data Science', 7200),
('Thomas Shelby', 'Columbia', 'Artificial Intelligence', 22000),
('John Wick', 'Oxford', 'Machine Learning', 5000),
('Bruce Wayne', 'MIT', 'Cybersecurity', 4500),
('Clark Kent', 'Stanford', 'Robotics', 6200),
('Diana Prince', 'Oxford', 'Quantum Computing', 5200),
('Natasha Romanoff', 'Cambridge', 'Bioinformatics', 14000),
('Steve Rogers', 'MIT', 'Software Engineering', 4500),
('Bruce Banner', 'Columbia', 'Cloud Computing', 11000),
('Wanda Maximoff', 'Cambridge', 'Data Analytics', 6000),
('Stephen Strange', 'MIT', 'Quantum Mechanics', 5000),
('Thor Odinson', 'Columbia', 'Data Science', 48000);

CREATE TABLE software (
Programmer_Name VARCHAR(100),
Software_Name VARCHAR(100),
Developed_In VARCHAR(100),
Software_Cost DECIMAL(10, 2),
Development_Cost DECIMAL(10, 2),
Sold INT,
FOREIGN KEY (Programmer_Name) REFERENCES programmers(Programmer_Name)
);

INSERT INTO software (Programmer_Name, Software_Name, Developed_In,
Software_Cost, Development_Cost, Sold) VALUES
('Tony Stark', 'Jarvis', 'Python', 15000, 30000, 150),
('Peter Parker', 'Spider Tracker', 'JavaScript', 8000, 20000, 85),
('Thomas Shelby', 'AI Advisor', 'Python', 20000, 50000, 70),
('John Wick', 'Assassin App', 'Java', 18000, 35000, 60),
('Bruce Wayne', 'Bat Computer', 'C#', 25000, 60000, 90),
('Clark Kent', 'Super Scanner', 'Java', 12000, 30000, 55),
('Diana Prince', 'Lasso of Truth', 'Ruby', 10000, 25000, 45),
('Natasha Romanoff', 'Black Widow Network', 'Go', 14000, 35000, 75),
('Steve Rogers', 'Shield Defense', 'C++', 16000, 40000, 80),
('Bruce Banner', 'Hulk Smash App', 'Python', 14000, 30000, 65),
('Wanda Maximoff', 'Hex Control', 'Swift', 12000, 28000, 50),
('Stephen Strange', 'Time Manipulator', 'Fortran', 16000, 45000, 70),
('Thor Odinson', 'Mjolnir Control', 'R', 18000, 50000, 100);

select * from programmers; 
select * from studies;
select * from software;

select programmer_name,dob from programmers;
select programmer_name from programmers where primary_language = 'python';
select programmer_name, doj from programmers where year(doj)>2000;
select programmer_name, salary from programmers where gender = 'f';
select programmer_name, dob from programmers order by dob asc;
select programmer_name, secondary_language from programmers where secondary_language = 'java';
select * from programmers where salary > 15000;
select programmer_name,dob from programmers where primary_language = 'c++' and year(dob) < 1970;

select software_name from software where developed_in = 'java';

select course from studies where institute = 'mit';

-- aggregate functions 
select avg(salary) as Average_Salary from programmers;
select count(programmer_name) as Total_number_of_emp_with_pl_python from programmers where primary_language = 'python';
select max(salary) as high_salaried from programmers;
select sum(development_cost) as TotalDevelopmentCost from software;
select avg(course_fee) as avgCourseFee from studies;

-- STRING FUNCTION
SELECT UPPER(PROGRAMMER_NAME) AS UPPER_CASE_NAME FROM PROGRAMMERS;
SELECT LOWER(PROGRAMMER_NAME) AS LOWER_CASE_NAME FROM PROGRAMMERS;
SELECT PROGRAMMER_NAME,LOWER(PRIMARY_LANGUAGE) AS LOWER_CASE_LANG FROM PROGRAMMERS;

SELECT PROGRAMMER_NAME, primary_language FROM PROGRAMMERS WHERE LOWER(PRIMARY_LANGUAGE) = 'python';

select programmer_name,length(programmer_name) as len_name from programmers order by len_name desc;

select programmer_name from programmers where char_length(programmer_name) = 12;

select lpad(programmer_name,20,'k') as FullName from programmers;
select rpad(programmer_name,20,'k') as FullName from programmers;

select substring(programmer_name,2,6) as substring from programmers;
select left(programmer_name, 6) as left_substr from programmers;
select mid(programmer_name, 6) as mid_substr from programmers;
select right(programmer_name, 6) as left_substr from programmers;

select substring(programmer_name,-8,6) as substring from programmers;

SELECT LOCATE(' ', 'TONY STARK');
SELECT COURSE, LOCATE('SCIENCE', COURSE) AS POS FROM STUDIES;
SELECT COURSE FROM STUDIES WHERE position('SCIENCE' IN COURSE);

SELECT CONCAT(PROGRAMMER_NAME, ' writes code in ', PRIMARY_LANGUAGE) as stmt from programmers;
SELECT CONCAT(PROGRAMMER_NAME, ' writes code in ', PRIMARY_LANGUAGE, '') as stmt from programmers;
select concat_ws( programmer_name, primary_language , secondary_language ) as comma_seprated from programmers;

select repeat('=',30) as seprator;

SELECT CONCAT(
    LOWER(LEFT(programmer_name, LOCATE(' ', programmer_name) - 1)),
    '.',
    LOWER(SUBSTRING(programmer_name, LOCATE(' ', programmer_name) + 1)),
    '@avengers.com'
) AS email
FROM programmers;

select programmer_name, course from studies where locate('data', course)>0;

SELECT RPAD(Programmer_Name, 20, ' ') AS Name, Salary FROM Programmers ORDER BY Salary DESC;

SELECT Software_Name, CHAR_LENGTH(Software_Name) AS Name_Length FROM Software ORDER BY Name_Length DESC;