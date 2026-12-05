-- Database Creation
create database regEX;
use regEX;

-- Table Creation
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Gender ENUM('Male', 'Female', 'Other'),
    DateOfBirth DATE,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    HireDate DATE NOT NULL,
    JobTitle VARCHAR(100),
    Department VARCHAR(100),
    Salary DECIMAL(10,2),
    ManagerID INT,
    City VARCHAR(50),
    State VARCHAR(50),
    Country VARCHAR(50),
    Status ENUM('Active', 'Inactive') DEFAULT 'Active',
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID)
);

INSERT INTO Employees
(FirstName, LastName, Gender, DateOfBirth, Email, Phone, HireDate, JobTitle, Department, Salary, ManagerID, City, State, Country)
VALUES
('Raj', 'Sharma', 'Male', '1995-04-15', 'raj.sharma@email.com', '9876543210', '2022-01-10', 'Software Engineer', 'IT', 60000, NULL, 'Hyderabad', 'Telangana', 'India'),

('Priya', 'Reddy', 'Female', '1998-08-20', 'priya.reddy@email.com', '9876543211', '2023-03-15', 'Data Analyst', 'Analytics', 55000, 1, 'Bengaluru', 'Karnataka', 'India'),

('Amit', 'Verma', 'Male', '1992-11-12', 'amit.verma@email.com', '9876543212', '2021-07-05', 'HR Manager', 'HR', 70000, NULL, 'Pune', 'Maharashtra', 'India'),

('Sneha', 'Patel', 'Female', '1997-05-30', 'sneha.patel@email.com', '9876543213', '2024-02-01', 'QA Engineer', 'IT', 50000, 1, 'Ahmedabad', 'Gujarat', 'India'),

('Arjun', 'Kumar', 'Male', '1996-09-18', 'arjun.kumar@email.com', '9876543214', '2022-09-12', 'Database Administrator', 'IT', 65000, 1, 'Chennai', 'Tamil Nadu', 'India');

-- regEX
SELECT * FROM Employees WHERE Email REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$';

use project_2_upgrad;
select programmer_name from programmers where programmer_name regexp '^br';
select programmer_name from programmers where programmer_name regexp 'er$';
select programmer_name from programmers where programmer_name regexp '^T';
select programmer_name from programmers where programmer_name regexp '[nr]$';
select programmer_name from programmers where programmer_name regexp 'ar';
select programmer_name from programmers where programmer_name regexp '^[A-Za-z]+ [A-Za-z]+$';
select course from studies where course regexp '[0-9]';
select software_name from software where software_name regexp '^[AEIOUaeiou]';
select programmer_name from programmers where programmer_name regexp 'bruce|thor';
select programmer_name from programmers where programmer_name regexp '([a-zA-Z])\\1';
select course from studies where course regexp '^[A-D]';
select programmer_name, regexp_substr(programmer_name,'^[^ ]+') as first_name from programmers;
select programmer_name, regexp_replace(programmer_name,'[aeiouAEIOU]','*') aS MASKED from programmers;
select course, regexp_instr(course,'[A-Z][a-z]+ing') as gernud_pos from studies;

SELECT
    CONCAT(
        UPPER(LEFT(Programmer_Name, 1)),
        LOWER(SUBSTRING(Programmer_Name, 2))
    ) AS Name_Formatted,
    DATE_FORMAT(DOB, '%D %M %Y') AS Date_Of_Birth,
    TIMESTAMPDIFF(YEAR, DOB, CURDATE()) AS Age,
    CONCAT(Primary_Language, ' / ', Secondary_Language) AS Languages,
    CONCAT('$', FORMAT(Salary, 2)) AS Monthly_Salary
FROM programmers
ORDER BY Age DESC;

select programmer_name, monthname(dob) as birthmonth from programmers where monthname(dob) regexp '^[AEIOUaeiou]';

select programmer_name,lower(concat(replace(left(programmer_name,locate(' ',programmer_name)-1),' ',''),'-',year(dob))) as user_name from programmers;

SELECT
    Programmer_Name,
    DOJ,
    TIMESTAMPDIFF(YEAR, DOJ, CURDATE()) AS tenure
FROM programmers
WHERE TIMESTAMPDIFF(YEAR, DOJ, CURDATE()) > 20
    AND Programmer_Name REGEXP '^[AEIOU]';
    
SELECT
    RPAD(UPPER(Programmer_Name), 25, ' ') AS Name_Display,
    LPAD(CONCAT(TIMESTAMPDIFF(YEAR, DOJ, CURDATE()), ' yrs'), 10, ' ') AS Tenure,
    LPAD(CONCAT('₹', Salary), 12, ' ') AS Salary_Display
FROM programmers
ORDER BY Salary DESC;