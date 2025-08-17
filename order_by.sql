select * from employees order by first_name desc;
select * from employees order by first_name asc; -- asc is default
select * from employees order by hire_date desc;
select * from transactions;
select * from transactions order by customer_id desc ;
select * from transactions order by customer_id desc, amount desc;
-- amount is secondary parameter if 2 customer_id are the same
