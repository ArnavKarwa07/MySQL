select * from transactions;
select * from customers;
select * from transactions inner join customers 
on transactions.customer_id = customers.customer_id;
select * from customers inner join transactions
on customers.customer_id = transactions.customer_id;
-- join together matching rows
select * from transactions left join customers 
on transactions.customer_id = customers.customer_id;
select * from customers left join transactions
on customers.customer_id = transactions.customer_id;
-- everything on the left + inner join 
select * from transactions right join customers 
on transactions.customer_id = customers.customer_id;
select * from customers right join transactions
on customers.customer_id = transactions.customer_id;
-- everything on the right + inner join 

-- self joins
-- join another copy of table to itself - used to compare rows and display hierarchy of data
select * from customers;
alter table customers add refferal_id int;
alter table customers rename column refferal_id to referral_id;
update customers set referral_id = 1 where customer_id = 2;
update customers set referral_id = 2 where customer_id = 3;
update customers set referral_id = 2 where customer_id = 4;
select * from customers;
select a.customer_id, a.first_name, a.last_name,
concat( b.first_name," ", b.last_name) as referred_by
from customers as A inner join customers as B on a.referral_id = b.customer_id;
select a.customer_id, a.first_name, a.last_name,
concat( b.first_name," ", b.last_name) as referred_by
from customers as A left join customers as B on a.referral_id = b.customer_id;
select a.customer_id, a.first_name, a.last_name,
concat( b.first_name," ", b.last_name) as referred_by
from customers as A right join customers as B on a.referral_id = b.customer_id; -- makes no sense

select * from employees;
insert into employees values(5,"Mary","Jane",10.50,"Asst. Manager","2024-01-02");
alter table employees add supervisor_id int;
update employees set supervisor_id = 5 where employee_id between 2 and 4;
update employees set supervisor_id = 1 where employee_id = 5;

select a.first_name, a.last_name, concat(b.first_name," ", b.last_name) as Supervisor
from employees as a inner join employees as b on a.supervisor_id = b.employee_id;
select a.first_name, a.last_name, concat(b.first_name," ", b.last_name) as Supervisor
from employees as a left join employees as b on a.supervisor_id = b.employee_id;

-- Self join with WHERE clause
SELECT a.customer_id, a.first_name, a.last_name,
       concat(b.first_name, ' ', b.last_name) AS referred_by
FROM customers AS a 
INNER JOIN customers AS b ON a.referral_id = b.customer_id
WHERE a.customer_id > 1; -- Add your condition here