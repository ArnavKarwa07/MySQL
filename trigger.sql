-- triggers
select * from employees;
alter table employees add column salary decimal(10,2) after hourly_pay;
update employees set salary = hourly_pay * 2500;

create trigger before_hourly_pay_update
before update on employees for each row
set NEW.salary = (NEW.hourly_pay * 2500);

update employees set hourly_pay = 55.00 where employee_id = 1;
select * from employees; -- salary auto updated
update employees set hourly_pay = hourly_pay + 1;
select * from employees; -- salary auto updated

delete from employees where employee_id = 5;

create trigger before_hourly_pay_insert
before insert on employees for each row
set NEW.salary = (NEW.hourly_pay * 2500);

insert into employees values (5,"Mary","Jane",11.50, NULL,"Asst. Manager","2024-01-02",1); -- no need to input salary it will be auto updated
select * from employees; -- salary auto updated

create table expenses(expense_id int primary key, expense_name varchar(50), expense_total decimal(10,2));
insert into expenses values (1,"salaries",0), (2,"supplies",0),(3,"taxes",0);
select * from expenses;
update expenses set expense_total = (select sum(salary) from employees) 
	where expense_name = "salaries";

create trigger after_salary_delete
after delete on employees for each row 
update expenses set expense_total = expense_total - OLD.salary 
where expense_name ="salaries";

delete from employees where employee_id = 5;
select * from expenses;

create trigger after_salary_insert
after insert on employees for each row
update expenses set expense_total = expense_total + new.salary 
where expense_name = "salaries";

select * from expenses;
select * from employees;
insert into employees values (5,"Mary","Jane",11.50, NULL,"Asst. Manager","2024-01-02",1);
select * from expenses;
select * from employees;

create trigger after_salary_update
after update on employees for each row
update expenses set expense_total = expense_total + (NEW.salary - OLD.salary)
where expense_name = "salaries";
select * from expenses;
select * from employees;
update employees set hourly_pay = 40 where employee_id = 5;
select * from expenses;
select * from employees;