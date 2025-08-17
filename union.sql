-- UNION
create table income (income_name varchar(20), amount int);
insert into income values ("orders",1000000),("merch",50000),("services", 125000);
create table expenses (expense_name varchar(20), amount int);
insert into expenses values ("wages",-250000),("tax",-50000),("repairs",-15000);
select * from income;
select * from expenses;
select * from income union select * from expenses;
drop table income;
drop table expenses;

-- select * from employees union select * from customers;
-- Error Code: 1222. The used SELECT statements have a different number of columns
select first_name, last_name from employees union select first_name, last_name from customers;
select first_name, last_name from employees union all select first_name, last_name from customers;
-- all includes duplicates
