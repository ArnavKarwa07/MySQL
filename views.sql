select * from employees;
create view employee_attendance as select first_name, last_name from employees;
select * from employee_attendance; -- can be interact with as an normal table
drop view employee_attendance;
select * from customers;
alter table customers add column email varchar(50);
update customers set email = "ak@gmail.com" where customer_id =1;
update customers set email = "jd@gmail.com" where customer_id =2;
update customers set email = "ws@gmail.com" where customer_id =3;
update customers set email = "sg@gmail.com" where customer_id =4;
create view customer_email as select email from customers;
select * from customer_email;
insert into customers values (5,"Krish","Lodha",NULL, "kl@gmail.com");
select * from customer_email;
-- auto updates new added data
