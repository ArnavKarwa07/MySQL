-- Logical operators
select * from employees;
alter table employees add column job varchar(25) after hourly_pay;
select * from employees;
update employees set job ="Manager" where employee_id = 1;
update employees set job ="Cook" where employee_id = 3;
update employees set job ="Cashier" where employee_id = 2;
update employees set job ="Cashier" where employee_id = 4;
select * from employees;
select * from employees where hire_date < "2023-01-01" and job = "Cashier";
select * from employees where hire_date < "2023-01-01" or job = "Cashier";
select * from employees where not job = "Cashier";
select * from employees where hire_date between "2021-01-01" and "2023-01-01";
select * from employees where job in("cook","manager");
