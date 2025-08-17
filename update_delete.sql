select * from employees;
update employees set hourly_pay = 10.00, hire_date = "2025-01-01" where employee_id = 5;
select * from employees;
-- delete from employees; -- this deletes all rows
delete from employees where employee_id = 5;
select * from employees;