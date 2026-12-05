use operations;

create view view_union as
SELECT ID, NAME, CITY FROM CUSTOMERS_2023
UNION
SELECT ID, NAME, CITY FROM CUSTOMERS_2024;

select * from view_union;