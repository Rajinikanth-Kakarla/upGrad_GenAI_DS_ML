-- SQL PRACTICE ARENA V2
-- DATABASE + ALL TABLES/DATA + 100 REFERENCE QUERIES

create database if not exists sql_practice_arena;
use sql_practice_arena;

-- tables and seed data from the source file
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

-- 100 reference queries from the source file
-- q1
SELECT * FROM employees;

-- q2
SELECT name, salary FROM employees;

-- q3
SELECT name, salary AS annual_pay FROM employees;

-- q4
SELECT product_name, price - cost AS unit_profit FROM products;

-- q5
SELECT * FROM employees WHERE department = 'Engineering';

-- q6
SELECT name, salary FROM employees WHERE salary > 80000;

-- q7
SELECT * FROM customers WHERE city = 'Mumbai';

-- q8
SELECT name, department, salary FROM employees WHERE department = 'Engineering' AND salary > 90000;

-- q9
SELECT name, department FROM employees WHERE department = 'HR' OR department = 'Sales';

-- q10
SELECT product_name, category FROM products WHERE category != 'Electronics';

-- q11
SELECT name, salary FROM employees WHERE salary BETWEEN 70000 AND 95000;

-- q12
SELECT product_name, price FROM products WHERE price BETWEEN 50 AND 500;

-- q13
SELECT name, department FROM employees WHERE department IN ('Marketing', 'HR', 'Sales');

-- q14
SELECT name, city FROM customers WHERE city IN ('Mumbai', 'Delhi', 'Bangalore');

-- q15
SELECT name, city FROM customers WHERE name LIKE 'A%';

-- q16
SELECT name, city FROM employees WHERE city LIKE '%New%';

-- q17
SELECT name, salary FROM employees ORDER BY salary DESC;

-- q18
SELECT name, age FROM customers ORDER BY age ASC;

-- q19
SELECT name, department, salary FROM employees ORDER BY department ASC, salary DESC;

-- q20
SELECT name, tier, age, total_spent FROM customers WHERE tier IN ('Gold','Platinum') AND age > 30 ORDER BY total_spent DESC;

-- q21
SELECT COUNT(*) AS total_employees FROM employees;

-- q22
SELECT COUNT(salary) AS employees_with_salary FROM employees;

-- q23
SELECT SUM(revenue) AS total_revenue FROM sales;

-- q24
SELECT ROUND(AVG(salary), 2) AS avg_salary FROM employees;

-- q25
SELECT SUM(revenue) AS q1_revenue FROM sales WHERE quarter = 'Q1' AND year = 2024;

-- q26
SELECT COUNT(*) AS hv_customers FROM customers WHERE total_spent > 10000;

-- q27
SELECT MAX(price) AS max_price, MIN(price) AS min_price FROM products;

-- q28
SELECT department, COUNT(*) AS employee_count FROM employees GROUP BY department;

-- q29
SELECT department, ROUND(AVG(salary), 2) AS avg_salary FROM employees GROUP BY department;

-- q30
SELECT region, ROUND(SUM(revenue), 2) AS total_revenue FROM sales GROUP BY region ORDER BY total_revenue DESC;

-- q31
SELECT city, COUNT(*) AS num_customers FROM customers GROUP BY city ORDER BY num_customers DESC;

-- q32
SELECT rep, ROUND(SUM(revenue), 2) AS total_revenue, SUM(quantity) AS total_quantity, COUNT(*) AS num_deals FROM sales GROUP BY rep ORDER BY total_revenue DESC;

-- q33
SELECT department, COUNT(*) AS num_employees FROM employees GROUP BY department HAVING COUNT(*) > 2;

-- q34
SELECT department, ROUND(AVG(salary), 2) AS avg_salary FROM employees GROUP BY department HAVING AVG(salary) > 75000;

-- q35
SELECT rep, ROUND(SUM(revenue), 2) AS total_revenue FROM sales GROUP BY rep HAVING SUM(revenue) > 20000 ORDER BY total_revenue DESC;

-- q36
SELECT DISTINCT department FROM employees;

-- q37
SELECT DISTINCT city FROM customers ORDER BY city;

-- q38
SELECT COUNT(DISTINCT product) AS unique_products FROM sales;

-- q39
SELECT product_name, price, ROUND(price * 1.15, 2) AS marked_up_price FROM products;

-- q40
SELECT product_name, ROUND((price - cost) / price * 100, 2) AS margin_pct FROM products ORDER BY margin_pct DESC;

-- q41
SELECT rep, product, revenue, quantity, ROUND(revenue / quantity, 2) AS revenue_per_unit FROM sales ORDER BY revenue_per_unit DESC;

-- q42
SELECT product_name, ROUND(ABS(price - cost), 2) AS abs_profit FROM products;

-- q43
-- SELECT product_name, price, CAST(price AS INTEGER) + CASE WHEN price > CAST(price AS INTEGER) THEN 1 ELSE 0 END AS price_ceil, CAST(price AS INTEGER) AS price_floor FROM products;
select product_name, price, ceil(price) as price_ceil, floor(price) as price_floor from products;

-- q44
SELECT rep, product, revenue, ROUND(SQRT(revenue), 2) AS sqrt_revenue FROM sales;

-- q45
SELECT product_name, stock, POWER(stock, 2) AS stock_squared FROM products WHERE stock IS NOT NULL;

-- q46
SELECT rep, ROUND(SUM(revenue), 2) AS rep_revenue, ROUND(SUM(revenue) * 100.0 / (SELECT SUM(revenue) FROM sales), 2) AS pct_of_total FROM sales GROUP BY rep ORDER BY pct_of_total DESC;

-- q47
SELECT product_name, price, cost, ROUND(price / cost, 2) AS markup_multiplier FROM products ORDER BY markup_multiplier DESC;

-- q48
SELECT rep, COUNT(*) AS num_deals, ROUND(AVG(revenue), 2) AS avg_deal_size FROM sales GROUP BY rep ORDER BY avg_deal_size DESC;

-- q49
SELECT product, ROUND(SUM(revenue), 2) AS total_revenue, SUM(quantity) AS total_quantity, ROUND(SUM(revenue) / SUM(quantity), 2) AS revenue_per_unit FROM sales GROUP BY product ORDER BY revenue_per_unit DESC;

-- q50
SELECT name, department FROM employees WHERE salary IS NULL;

-- q51
SELECT product_name, stock FROM products WHERE stock IS NOT NULL;

-- q52
SELECT name, COALESCE(salary, 0) AS salary FROM employees;

-- q53
SELECT COUNT(*) AS total_customers, COUNT(total_spent) AS with_spend_data, COUNT(*) - COUNT(total_spent) AS missing_data FROM customers;

-- q54
SELECT name, tier, IFNULL(total_spent, 0) AS total_spent FROM customers ORDER BY total_spent DESC;

-- q55
SELECT department, MAX(salary) AS max_salary, MIN(salary) AS min_salary FROM employees GROUP BY department;

-- q56
SELECT product_name, price, IFNULL(stock, 0) AS stock, ROUND(price * IFNULL(stock, 0), 2) AS stock_value FROM products;

-- q57
SELECT name, salary, CASE WHEN salary > 90000 THEN 'High Earner' WHEN salary >= 70000 THEN 'Mid Earner' ELSE 'Entry Level' END AS salary_category FROM employees WHERE salary IS NOT NULL;

-- q58
SELECT SUM(CASE WHEN salary > 90000 THEN 1 ELSE 0 END) AS high_earners, SUM(CASE WHEN salary BETWEEN 70000 AND 90000 THEN 1 ELSE 0 END) AS mid_earners, SUM(CASE WHEN salary < 70000 THEN 1 ELSE 0 END) AS low_earners FROM employees;

-- q59
SELECT region, COUNT(*) AS num_sales, ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sales), 1) AS pct_of_total FROM sales GROUP BY region ORDER BY pct_of_total DESC;

-- q60
SELECT product, ROUND(SUM(quantity) * 1.0 / COUNT(*), 2) AS avg_units_per_sale FROM sales GROUP BY product ORDER BY avg_units_per_sale DESC;

-- q61
SELECT department, COUNT(*) AS num_employees, ROUND(AVG(salary), 0) AS avg_salary, SUM(salary) AS total_salary FROM employees WHERE salary IS NOT NULL GROUP BY department HAVING AVG(salary) > 80000 ORDER BY avg_salary DESC;

-- q62
SELECT quarter, ROUND(SUM(revenue), 2) AS total_revenue, COUNT(*) AS num_transactions, ROUND(SUM(revenue) / COUNT(*), 2) AS avg_revenue_per_transaction FROM sales WHERE year = 2024 GROUP BY quarter ORDER BY quarter;

-- q63
SELECT region, ROUND(SUM(revenue), 2) AS total_revenue, MAX(revenue) AS max_sale, MIN(revenue) AS min_sale, MAX(revenue) - MIN(revenue) AS revenue_range FROM sales GROUP BY region ORDER BY total_revenue DESC;

-- q64
SELECT product_name, price, cost, ROUND((price-cost)/price*100, 2) AS margin_pct, CASE WHEN (price-cost)/price*100 > 60 THEN 'Premium' WHEN (price-cost)/price*100 >= 40 THEN 'Standard' ELSE 'Budget' END AS profit_tier FROM products ORDER BY margin_pct DESC;

-- q65
SELECT rep, COUNT(DISTINCT product) AS distinct_products FROM sales GROUP BY rep HAVING COUNT(DISTINCT product) > 2 ORDER BY rep;

-- q66
SELECT product, ROUND(SUM(revenue), 2) AS total_revenue, SUM(quantity) AS total_qty, ROUND(SUM(revenue)/SUM(quantity), 2) AS revenue_per_unit, CASE WHEN SUM(revenue) > 20000 THEN 'Hot Seller' WHEN SUM(revenue) >= 5000 THEN 'Steady' ELSE 'Low Volume' END AS performance FROM sales GROUP BY product ORDER BY total_revenue DESC;

-- q67
SELECT city, COUNT(*) AS num_employees, ROUND(AVG(salary), 0) AS avg_salary, SUM(salary) AS total_salary FROM employees WHERE salary IS NOT NULL GROUP BY city HAVING COUNT(*) >= 2 AND AVG(salary) > 70000 ORDER BY avg_salary DESC;

-- q68
SELECT name, tier, COALESCE(total_spent, 0) AS total_spent, CASE WHEN tier = 'Platinum' THEN 'VIP' WHEN tier = 'Gold' AND total_spent > 15000 THEN 'Loyal' WHEN tier = 'Silver' THEN 'Regular' ELSE 'New' END AS customer_status FROM customers ORDER BY total_spent DESC;

-- q69
SELECT region, ROUND(SUM(CASE WHEN product = 'Laptop Pro' THEN revenue ELSE 0 END), 2) AS laptop_revenue, ROUND(SUM(CASE WHEN product != 'Laptop Pro' THEN revenue ELSE 0 END), 2) AS other_revenue FROM sales GROUP BY region ORDER BY region;

-- q70
SELECT name, department, hire_year, city, salary FROM employees WHERE hire_year BETWEEN 2018 AND 2020 AND department NOT IN ('HR','Marketing') AND salary > 80000 AND (city LIKE '%New%' OR city LIKE '%San%') ORDER BY salary DESC;

-- q71
SELECT category, COUNT(*) AS num_products, ROUND(AVG(price), 2) AS avg_price, ROUND(SUM(price * IFNULL(stock, 0)), 2) AS total_stock_value, ROUND(AVG((price-cost)/price*100), 2) AS avg_margin_pct FROM products GROUP BY category ORDER BY avg_margin_pct DESC;

-- q72
SELECT city, COUNT(*) AS num_customers, ROUND(AVG(total_spent), 2) AS avg_spent FROM customers WHERE total_spent IS NOT NULL GROUP BY city HAVING COUNT(*) >= 2 AND AVG(total_spent) > 10000 ORDER BY avg_spent DESC;

-- q73
SELECT product_name, ROUND(price - cost, 2) AS profit_per_unit, CASE WHEN price - cost > 500 THEN 'High Margin' WHEN price - cost >= 100 THEN 'Medium Margin' ELSE 'Low Margin' END AS margin_category FROM products ORDER BY profit_per_unit DESC;

-- q74
SELECT quarter, region, ROUND(SUM(revenue), 2) AS total_revenue FROM sales WHERE region IN ('North','South') GROUP BY quarter, region ORDER BY quarter, region;

-- q75
SELECT product_name, price, cost, ROUND(price/cost, 2) AS price_to_cost_ratio FROM products WHERE category = 'Electronics' AND price/cost > 2.0 ORDER BY price_to_cost_ratio DESC;

-- q76
SELECT product, COUNT(DISTINCT quarter) AS quarters_present FROM sales WHERE year = 2024 GROUP BY product HAVING COUNT(DISTINCT quarter) = 4 ORDER BY product;

-- q77
SELECT name, department, city, salary FROM employees WHERE salary BETWEEN 60000 AND 100000 AND department != 'Engineering' AND (city LIKE 'C%' OR city LIKE 'L%') ORDER BY salary DESC;

-- q78
SELECT rep, ROUND(SUM(revenue), 2) AS total_revenue, SUM(quantity) AS total_quantity, ROUND(SUM(revenue)/SUM(quantity), 2) AS revenue_per_unit, CASE WHEN SUM(revenue)/SUM(quantity) > 700 THEN 'Efficient' ELSE 'Average' END AS efficiency_label FROM sales GROUP BY rep ORDER BY revenue_per_unit DESC;

-- q79
SELECT category, COUNT(*) AS total_products, SUM(CASE WHEN stock IS NULL THEN 1 ELSE 0 END) AS null_stock_count, ROUND(AVG(price), 2) AS avg_price, ROUND(SUM(price * IFNULL(stock, 0)), 2) AS total_stock_value, ROUND(AVG((price-cost)/price*100), 2) AS avg_margin_pct FROM products GROUP BY category ORDER BY total_stock_value DESC;

-- q80
SELECT rep, ROUND(SUM(revenue), 2) AS total_revenue, COUNT(DISTINCT product) AS distinct_products, COUNT(*) AS num_transactions, ROUND(SUM(revenue)/SUM(quantity), 2) AS revenue_per_unit, CASE WHEN SUM(revenue) > 30000 THEN 'Star' WHEN SUM(revenue) >= 15000 THEN 'Good' ELSE 'Developing' END AS performance_tier FROM sales GROUP BY rep ORDER BY total_revenue DESC;

-- q81
SELECT c.name, o.order_date, o.total_amount FROM customers c INNER JOIN orders o ON c.customer_id = o.customer_id WHERE o.status = 'Delivered' ORDER BY o.order_date;

-- q82
SELECT c.name, c.city, c.tier FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id WHERE o.order_id IS NULL;

-- q83
SELECT p.category, ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue FROM order_items oi JOIN orders o ON oi.order_id = o.order_id JOIN products p ON oi.product_id = p.product_id WHERE o.status = 'Delivered' GROUP BY p.category ORDER BY total_revenue DESC;

-- q84
SELECT e.name AS employee, m.name AS manager FROM employees e LEFT JOIN employees m ON e.manager_id = m.emp_id ORDER BY e.name;

-- q85
SELECT name AS contact_name FROM customers WHERE tier = 'Platinum' UNION SELECT name FROM employees WHERE salary > 95000 ORDER BY contact_name;

-- q86
SELECT name, department, salary FROM employees WHERE salary > (SELECT AVG(salary) FROM employees) ORDER BY salary DESC;

-- q87
WITH avg_sal AS (SELECT AVG(salary) AS company_avg FROM employees) SELECT name, department, salary FROM employees, avg_sal WHERE salary > company_avg ORDER BY salary DESC;

-- q88
WITH customer_totals AS (SELECT c.customer_id, c.name, SUM(o.total_amount) AS total_order_amount FROM customers c JOIN orders o ON c.customer_id = o.customer_id WHERE o.status = 'Delivered' GROUP BY c.customer_id, c.name), avg_total AS (SELECT AVG(total_order_amount) AS avg_amt FROM customer_totals) SELECT name, ROUND(total_order_amount, 2) AS total_order_amount FROM customer_totals, avg_total WHERE total_order_amount > avg_amt ORDER BY total_order_amount DESC;

-- q89
SELECT order_date, total_amount, ROUND(SUM(total_amount) OVER (ORDER BY order_date, order_id), 2) AS cumulative_revenue FROM orders WHERE status = 'Delivered' ORDER BY order_date, order_id;

-- q90
SELECT name, tier, total_spent, SUM(total_spent) OVER (PARTITION BY tier) AS tier_total, ROUND(total_spent * 100.0 / SUM(total_spent) OVER (PARTITION BY tier), 2) AS pct_of_tier FROM customers WHERE total_spent IS NOT NULL ORDER BY tier ASC, pct_of_tier DESC;

-- q91
SELECT category, product_name, price, rn FROM (SELECT category, product_name, price, ROW_NUMBER() OVER (PARTITION BY category ORDER BY price DESC) AS rn FROM products) WHERE rn <= 2 ORDER BY category, rn;

-- q92
SELECT rep, product, quantity, ROW_NUMBER() OVER (PARTITION BY rep ORDER BY quantity DESC) AS rn, RANK() OVER (PARTITION BY rep ORDER BY quantity DESC) AS rnk, DENSE_RANK() OVER (PARTITION BY rep ORDER BY quantity DESC) AS drnk FROM sales ORDER BY rep, rn;

-- q93
-- WITH monthly AS (SELECT strftime('%Y-%m', order_date) AS year_month, SUM(total_amount) AS monthly_revenue FROM orders WHERE status = 'Delivered' GROUP BY year_month) SELECT year_month, monthly_revenue, LAG(monthly_revenue) OVER (ORDER BY year_month) AS prev_month_revenue, ROUND((monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY year_month)) * 100.0 / LAG(monthly_revenue) OVER (ORDER BY year_month), 2) AS mom_growth_pct FROM monthly ORDER BY year_month;

-- q94
-- WITH repeat_customers AS (SELECT customer_id FROM orders WHERE status = 'Delivered' GROUP BY customer_id HAVING COUNT(*) >= 2) SELECT o.customer_id, o.order_date, LAG(o.order_date) OVER (PARTITION BY o.customer_id ORDER BY o.order_date) AS previous_order_date, CAST(julianday(o.order_date) - julianday(LAG(o.order_date) OVER (PARTITION BY o.customer_id ORDER BY o.order_date)) AS INTEGER) AS days_since_last FROM orders o WHERE o.status = 'Delivered' AND o.customer_id IN (SELECT customer_id FROM repeat_customers) ORDER BY o.customer_id, o.order_date;

-- q95
-- SELECT CASE strftime('%w', order_date) WHEN '0' THEN 'Sunday' WHEN '1' THEN 'Monday' WHEN '2' THEN 'Tuesday' WHEN '3' THEN 'Wednesday' WHEN '4' THEN 'Thursday' WHEN '5' THEN 'Friday' WHEN '6' THEN 'Saturday' END AS day_name, COUNT(*) AS order_count FROM orders GROUP BY strftime('%w', order_date) ORDER BY strftime('%w', order_date);

-- q96
-- SELECT strftime('%Y', order_date) || '-Q' || ((CAST(strftime('%m', order_date) AS INTEGER) - 1) / 3 + 1) AS year_quarter, COUNT(*) AS order_count, ROUND(SUM(total_amount), 2) AS total_revenue FROM orders WHERE status = 'Delivered' AND strftime('%Y', order_date) = '2024' GROUP BY year_quarter ORDER BY year_quarter;

-- q97
SELECT name, SUBSTR(name, 1, INSTR(name, ' ') - 1) AS first_name, UPPER(SUBSTR(city, 1, 3)) AS city_code, UPPER(SUBSTR(name, 1, 1) || SUBSTR(name, INSTR(name, ' ') + 1, 1)) AS initials FROM employees ORDER BY emp_id;

-- q98
SELECT region, ROUND(SUM(CASE WHEN quarter = 'Q1' THEN revenue ELSE 0 END), 2) AS Q1, ROUND(SUM(CASE WHEN quarter = 'Q2' THEN revenue ELSE 0 END), 2) AS Q2, ROUND(SUM(CASE WHEN quarter = 'Q3' THEN revenue ELSE 0 END), 2) AS Q3, ROUND(SUM(CASE WHEN quarter = 'Q4' THEN revenue ELSE 0 END), 2) AS Q4 FROM sales WHERE year = 2024 GROUP BY region ORDER BY region;

-- q99
WITH cat_sales AS (SELECT p.category, p.product_id, p.product_name, SUM(oi.quantity) AS total_units FROM order_items oi JOIN orders o ON oi.order_id = o.order_id JOIN products p ON oi.product_id = p.product_id WHERE o.status = 'Delivered' GROUP BY p.category, p.product_id, p.product_name), ranked AS (SELECT category, product_id, product_name, total_units, ROW_NUMBER() OVER (PARTITION BY category ORDER BY total_units DESC, product_id ASC) AS rn FROM cat_sales) SELECT category, product_name, total_units FROM ranked WHERE rn = 1 ORDER BY category;

-- q100
-- WITH customer_stats AS (SELECT c.customer_id, c.name, COUNT(o.order_id) AS total_orders, ROUND(SUM(o.total_amount), 2) AS total_spent, MAX(o.order_date) AS last_order_date FROM customers c JOIN orders o ON c.customer_id = o.customer_id WHERE o.status = 'Delivered' GROUP BY c.customer_id, c.name) SELECT customer_id, name, total_orders, total_spent, last_order_date, CAST(julianday('2024-12-31') - julianday(last_order_date) AS INTEGER) AS days_since_last_order, CASE WHEN total_orders >= 4 AND total_spent > 10000 THEN 'Champion' WHEN total_orders >= 3 THEN 'Loyal' WHEN total_orders = 2 THEN 'Potential' ELSE 'New' END AS segment FROM customer_stats ORDER BY total_spent DESC;