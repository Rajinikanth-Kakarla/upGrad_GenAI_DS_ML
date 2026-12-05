-- stored procedures
use project_2_upgrad;

call getallprogrammers;

call getprogrammerbyname('john wick');

call getsalary('john wick',@sal);
select @sal;

set @sal = 15000;
call increment_sal(@sal);
select @sal;

call add_programmer('rajinikanth', 100000);

call get_sal_band('tony stark');

call whileloop();




