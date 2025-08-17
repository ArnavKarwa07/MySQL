use SQLcourse;
-- create table employees (
-- 	employee_id int,
--     first_name varchar(50),
--     last_name varchar(50),
--     hourly_pay decimal(5,2),
--     hire_date date
-- );
select * from employees;
rename table employees to workers;
select * from workers;
rename table workers to employees;
-- drop table employess;
alter table employees add column phone_number int;
select * from employees;
alter table employees rename column phone_number to email;
alter table employees modify column email varchar(50);
alter table employees modify email varchar(50) after last_name;
-- if you want the column to be first use the first keyword instead of after
select * from employees;
alter table employees drop column email;
select * from employees;