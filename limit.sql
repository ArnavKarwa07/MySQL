select * from customers;
select * from customers limit 3; -- 1st 3
select * from customers order by last_name desc limit 1;
select * from customers limit 1,1; -- 1st number is the offset
select * from employees;
select * from employees order by salary limit 2;