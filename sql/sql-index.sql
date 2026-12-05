-- indexing
use company_db;
create index idx_employee_email on emp (email);
show index from emp;
drop index idx_employee_email on emp;