-- Functions
select * from transactions;
select count(amount) as "count" from transactions;
select max(amount) from transactions; 
-- min --avg --sum
select * from employees;
select concat(first_name, " ",last_name) as full_name from employees;