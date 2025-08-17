-- group by
select * from transactions;
insert into transactions(amount, customer_id) values
(123.45, 4),(78.96, NULL),(10.30, 5);
alter table transactions add column order_date date;
update transactions set order_date = "2024-01-01"
 where transaction_id < 1003;
update transactions set order_date = "2024-01-03"
 where transaction_id >= 1003 and transaction_id < 1006;
update transactions set order_date = "2024-01-05" 
where transaction_id = 1006 or transaction_id = 1007;
select sum(amount) as total -- min,max,avg,count,etc
, order_date from transactions group by order_date;
select sum(amount), customer_id from transactions group by customer_id;
-- select count(amount), customer_id from transactions group by customer_id where count(amount)>1;
select count(amount), customer_id from transactions group by customer_id having count(amount)>1;
-- where does not work with group by use having instead

-- roll up -- extension of group by
		   -- produces another row and shows grand total (super-aggregate)
select * from transactions;
select sum(amount), order_date from transactions group by order_date with rollup;
select count(transaction_id), order_date from transactions group by order_date with rollup;
select count(transaction_id) as "no. of orders", customer_id from transactions group by customer_id with rollup;
select sum(hourly_pay), employee_id from employees group by employee_id with rollup;