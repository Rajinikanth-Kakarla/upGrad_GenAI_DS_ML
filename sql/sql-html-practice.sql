create database sql_practice;
use sql_practice;

CREATE TABLE employees (
  emp_id INTEGER, name TEXT, department TEXT,
  salary INTEGER, hire_year INTEGER, city TEXT, manager_id INTEGER
);
INSERT INTO employees VALUES
(1,'Alice Johnson','Engineering',95000,2019,'New York',NULL),
(2,'Bob Smith','Marketing',72000,2020,'Chicago',1),
(3,'Carol White','Engineering',88000,2018,'New York',1),
(4,'David Brown','HR',65000,2021,'Chicago',1),
(5,'Eva Martinez','Marketing',78000,2019,'Los Angeles',2),
(6,'Frank Lee','Engineering',102000,2017,'San Francisco',1),
(7,'Grace Kim','HR',61000,2022,'New York',4),
(8,'Henry Davis','Sales',85000,2020,'Chicago',1),
(9,'Irene Chen','Sales',91000,2019,'Los Angeles',1),
(10,'Jack Wilson','Marketing',69000,2021,'San Francisco',2),
(11,'Karen Taylor','Engineering',97000,2018,'New York',1),
(12,'Leo Anderson','HR',NULL,2023,'Chicago',4);

CREATE TABLE products (
  product_id INTEGER, product_name TEXT, category TEXT,
  price REAL, cost REAL, stock INTEGER
);
INSERT INTO products VALUES
(1,'Laptop Pro','Electronics',1299.99,800.00,45),
(2,'Wireless Mouse','Electronics',29.99,12.00,150),
(3,'Office Chair','Furniture',449.99,200.00,30),
(4,'Standing Desk','Furniture',699.99,350.00,20),
(5,'Notebook Set','Stationery',15.99,5.00,500),
(6,'Pen Pack','Stationery',8.99,2.00,NULL),
(7,'Monitor 4K','Electronics',549.99,280.00,60),
(8,'Keyboard','Electronics',89.99,40.00,120),
(9,'Bookshelf','Furniture',199.99,90.00,25),
(10,'Whiteboard','Stationery',79.99,30.00,NULL);

CREATE TABLE customers (
  customer_id INTEGER, name TEXT, city TEXT,
  age INTEGER, tier TEXT, total_spent REAL
);
INSERT INTO customers VALUES
(1,'Priya Sharma','Mumbai',28,'Gold',15200.50),
(2,'Rahul Gupta','Delhi',35,'Silver',8900.00),
(3,'Anita Patel','Bangalore',42,'Platinum',32000.75),
(4,'Suresh Kumar','Chennai',31,'Bronze',2100.00),
(5,'Meera Nair','Mumbai',27,'Silver',7500.00),
(6,'Vijay Shah','Pune',38,'Gold',18900.00),
(7,'Deepa Iyer','Bangalore',45,'Platinum',41000.00),
(8,'Amit Joshi','Delhi',29,'Bronze',1800.50),
(9,'Kavita Singh','Mumbai',33,'Gold',22000.00),
(10,'Ravi Reddy','Hyderabad',41,'Silver',9800.00),
(11,'Sunita Verma','Pune',36,'Bronze',NULL),
(12,'Nikhil Mehta','Chennai',24,'Bronze',3200.00);

CREATE TABLE sales (
  sale_id INTEGER, rep TEXT, region TEXT,
  product TEXT, revenue REAL, quantity INTEGER,
  quarter TEXT, year INTEGER
);
INSERT INTO sales VALUES
(1,'Ravi','North','Laptop Pro',12999.90,10,'Q1',2024),
(2,'Priya','South','Wireless Mouse',899.70,30,'Q1',2024),
(3,'Arun','East','Office Chair',4499.90,10,'Q2',2024),
(4,'Meera','West','Laptop Pro',25999.80,20,'Q2',2024),
(5,'Ravi','North','Monitor 4K',5499.90,10,'Q3',2024),
(6,'Priya','South','Keyboard',1799.80,20,'Q3',2024),
(7,'Arun','East','Laptop Pro',6499.95,5,'Q4',2024),
(8,'Meera','West','Office Chair',8999.80,20,'Q4',2024),
(9,'Ravi','North','Notebook Set',319.80,20,'Q1',2024),
(10,'Deepak','South','Standing Desk',6999.90,10,'Q2',2024),
(11,'Arun','East','Monitor 4K',10999.80,20,'Q3',2024),
(12,'Deepak','South','Keyboard',2699.70,30,'Q4',2024),
(13,'Meera','West','Wireless Mouse',449.85,15,'Q1',2024),
(14,'Ravi','North','Standing Desk',3499.95,5,'Q2',2024),
(15,'Priya','South','Laptop Pro',19499.85,15,'Q3',2024);

CREATE TABLE departments (
  dept_id INTEGER, dept_name TEXT, location TEXT,
  budget INTEGER, head_emp_id INTEGER
);
INSERT INTO departments VALUES
(1,'Engineering','New York',2500000,1),
(2,'Marketing','Chicago',1200000,2),
(3,'HR','Chicago',600000,4),
(4,'Sales','Los Angeles',1800000,9),
(5,'Finance','New York',800000,NULL);

CREATE TABLE orders (
  order_id INTEGER, customer_id INTEGER, order_date TEXT,
  total_amount REAL, status TEXT, payment_method TEXT
);
INSERT INTO orders VALUES
(1001,3,'2023-10-15',2500.00,'Delivered','Credit Card'),
(1002,1,'2023-11-05',1800.00,'Delivered','UPI'),
(1003,6,'2023-11-20',3200.00,'Delivered','Credit Card'),
(1004,3,'2023-12-01',4100.00,'Delivered','Credit Card'),
(1005,7,'2023-12-15',5500.00,'Delivered','Net Banking'),
(1006,1,'2024-01-10',2200.00,'Delivered','UPI'),
(1007,9,'2024-01-18',3800.00,'Delivered','Credit Card'),
(1008,2,'2024-02-05',1500.00,'Delivered','COD'),
(1009,5,'2024-02-14',2100.00,'Delivered','UPI'),
(1010,6,'2024-02-28',1900.00,'Cancelled','Credit Card'),
(1011,3,'2024-03-12',3600.00,'Delivered','Credit Card'),
(1012,7,'2024-03-25',4200.00,'Delivered','Net Banking'),
(1013,1,'2024-04-08',2800.00,'Delivered','UPI'),
(1014,9,'2024-04-20',3100.00,'Shipped','Credit Card'),
(1015,8,'2024-05-03',950.00,'Delivered','COD'),
(1016,4,'2024-05-17',780.00,'Delivered','UPI'),
(1017,10,'2024-06-02',2400.00,'Delivered','Net Banking'),
(1018,3,'2024-06-15',5200.00,'Delivered','Credit Card'),
(1019,12,'2024-07-04',1100.00,'Delivered','COD'),
(1020,6,'2024-07-22',3400.00,'Delivered','Credit Card'),
(1021,1,'2024-08-10',2600.00,'Delivered','UPI'),
(1022,7,'2024-09-05',4800.00,'Delivered','Net Banking'),
(1023,9,'2024-09-18',3300.00,'Pending','Credit Card'),
(1024,2,'2024-10-12',1700.00,'Delivered','COD'),
(1025,5,'2024-11-20',2050.00,'Delivered','UPI');

CREATE TABLE order_items (
  order_item_id INTEGER, order_id INTEGER, product_id INTEGER,
  quantity INTEGER, unit_price REAL, discount_pct REAL
);
INSERT INTO order_items VALUES
(1,1001,1,1,1299.99,0),(2,1001,7,2,549.99,5),
(3,1002,4,2,699.99,10),(4,1002,5,5,15.99,0),(5,1002,6,10,8.99,0),
(6,1003,1,2,1299.99,5),(7,1003,8,3,89.99,0),
(8,1004,1,3,1299.99,0),(9,1004,8,2,89.99,0),
(10,1005,3,5,449.99,10),(11,1005,4,3,699.99,0),(12,1005,9,2,199.99,5),
(13,1006,7,3,549.99,0),(14,1006,2,5,29.99,0),
(15,1007,1,2,1299.99,0),(16,1007,4,1,699.99,0),(17,1007,3,1,449.99,0),
(18,1008,3,3,449.99,10),(19,1008,5,10,15.99,0),
(20,1009,4,2,699.99,5),(21,1009,8,3,89.99,0),
(22,1010,1,1,1299.99,0),(23,1010,7,1,549.99,0),
(24,1011,1,2,1299.99,5),(25,1011,3,2,449.99,0),
(26,1012,1,3,1299.99,10),(27,1012,4,1,699.99,0),
(28,1013,4,2,699.99,0),(29,1013,7,2,549.99,0),(30,1013,8,3,89.99,0),
(31,1014,1,2,1299.99,0),(32,1014,9,2,199.99,0),
(33,1015,3,2,449.99,0),(34,1015,5,3,15.99,0),
(35,1016,7,1,549.99,0),(36,1016,8,2,89.99,0),
(37,1017,4,2,699.99,5),(38,1017,9,4,199.99,0),
(39,1018,1,3,1299.99,5),(40,1018,4,1,699.99,0),(41,1018,7,1,549.99,0),
(42,1019,3,2,449.99,0),(43,1019,2,5,29.99,0),
(44,1020,1,2,1299.99,0),(45,1020,8,5,89.99,0),
(46,1021,1,2,1299.99,0),(47,1021,2,2,29.99,0),
(48,1022,1,3,1299.99,5),(49,1022,4,1,699.99,0),(50,1022,3,1,449.99,0),
(51,1023,1,2,1299.99,0),(52,1023,8,3,89.99,0),
(53,1024,3,3,449.99,5),(54,1024,6,20,8.99,0),
(55,1025,4,2,699.99,5),(56,1025,9,2,199.99,0);


-- q1: pull every row from employees
select * from employees;

-- q2: payroll column slim down
select name, salary from employees;

-- q3: rename a column on the fly
select name, salary as annual_pay from employees;

-- q4: compute per-unit profit
select product_name, price - cost as unit_profit from products;

-- q5: engineering team roster
select * from employees where department = 'Engineering';

-- q6: high-earners shortlist
select name, salary from employees where salary > 80000;

-- q7: mumbai customer list
select * from customers where city = 'Mumbai';

-- q8: senior engineers for leadership track
select name, department, salary from employees where department = 'Engineering' and salary > 90000;

-- q9: people-facing roles
select name, department from employees where department = 'HR' or department = 'Sales';

-- q10: everything except electronics
select product_name, category from products where category != 'Electronics';

-- q11: mid-level comp band
select name, salary from employees where salary between 70000 and 95000;

-- q12: mid-priced catalogue items
select product_name, price from products where price between 50 and 500;

-- q13: cross-department survey pool
select name, department from employees where department in ('Marketing', 'HR', 'Sales');

-- q14: metro target list
select name, city from customers where city in ('Mumbai', 'Delhi', 'Bangalore');

-- q15: alphabetical customer filter
select name, city from customers where name like 'A%';

-- q16: cities containing 'new'
select name, city from employees where city like '%New%';

-- q17: pay ranking - highest first
select name, salary from employees order by salary desc;

-- q18: customers - youngest first
select name, age from customers order by age asc;

-- q19: departmental pay board
select name, department, salary from employees order by department asc, salary desc;

-- q20: premium customers 30+
select name, tier, age, total_spent from customers where tier in ('Gold', 'Platinum') and age > 30 order by total_spent desc;

-- q21: total headcount
select count(*) as total_employees from employees;

-- q22: payroll-ready employee count
select count(salary) as employees_with_salary from employees;

-- q23: total revenue year-to-date
select sum(revenue) as total_revenue from sales;

-- q24: average salary (rounded)
select round(avg(salary), 2) as avg_salary from employees;

-- q25: q1 2024 revenue slice
select sum(revenue) as q1_revenue from sales where quarter = 'Q1' and year = 2024;

-- q26: high-value customer count
select count(*) as hv_customers from customers where total_spent > 10000;

-- q27: highest & lowest prices
select max(price) as max_price, min(price) as min_price from products;

-- q28: dept-wise headcount
select department, count(*) as employee_count from employees group by department;

-- q29: average salary per department
select department, round(avg(salary), 2) as avg_salary from employees group by department;

-- q30: regional revenue totals
select region, round(sum(revenue), 2) as total_revenue from sales group by region order by total_revenue desc;

-- q31: customer count per city
select city, count(*) as num_customers from customers group by city order by num_customers desc;

-- q32: multi-metric sales summary
select rep, round(sum(revenue), 2) as total_revenue, sum(quantity) as total_quantity, count(*) as num_deals from sales group by rep order by total_revenue desc;

-- q33: big departments only
select department, count(*) as num_employees from employees group by department having count(*) > 2;

-- q34: high-paying departments
select department, round(avg(salary), 2) as avg_salary from employees group by department having avg(salary) > 75000;

-- q35: top-performing reps
select rep, round(sum(revenue), 2) as total_revenue from sales group by rep having sum(revenue) > 20000 order by total_revenue desc;

-- q36: unique departments
select distinct department from employees;

-- q37: unique customer cities
select distinct city from customers order by city;

-- q38: unique products sold
select count(distinct product) as unique_products from sales;

-- q39: 15% price increase
select product_name, price, round(price * 1.15, 2) as marked_up_price from products;

-- q40: profit margin percentage
select product_name, round((price - cost) / price * 100, 2) as margin_pct from products order by margin_pct desc;
