USE SCHOOL;

SELECT * FROM EMPLOYEES;

SELECT LOWER('HELLO');

SELECT UPPER('hello');

SELECT LENGTH('HELLO');

SELECT TRIM('HELLO WORLD _ .');

SELECT LTRIM('_ ...   HELLO WORLD                                -');

SELECT RTRIM('_         ..       HELLO                  -');

SELECT SUBSTRING('MR. INDIAN HACKER', 5, 10);

SELECT SUBSTRING('MR. INDIAN HACKER', 5, 10) AS SUBSTRING;

SELECT CONCAT(F_NAME," ",L_NAME) AS FULL_NAME FROM EMPLOYEES;

SELECT REPLACE('RAJINIKANTH KAKARLA', 'KAKARLA', 'K.') AS NAME;

SELECT INSTR('RAJINIKANTH', 'AJ');
SELECT POSITION('LA' IN 'KAKARLA');
-- SELECT CHARINDEX('LA', 'KAKARLA'); -- MICROSOFT SQL COMMAND
SELECT LOCATE('LA','KAKARLA');

SELECT LPAD(42,5,0);
SELECT RPAD(42,5,0);

select now(); -- date + time
select curdate(); -- date
select current_date(); -- date
select current_time(); -- time

select current_timestamp();

select year('2026-07-31');
select month('2026-07-31');
select day('2026-07-31');

-- date arthematic
select date_add(now(),interval 30 day);
select date_sub(now(),interval 30 day);

select datediff(now(),'2026-07-15');

select date_format(now(), '%d-%b-%y');
select date_format(now(), '%D-%M-%Y');
select date_format(now(), '%d-%M-%Y');





