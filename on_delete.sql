-- on delete
-- on delete set null - when fk is deleted - replace fk with null
-- on delete cascade - when fk is delete - delete row
select * from transactions;
select * from customers;
delete from customers where customer_id = 4;
-- Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails (`sqlcourse`.`transactions`, CONSTRAINT `fk_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`))

alter table transactions drop foreign key fk_customer_id;
alter table transactions add constraint fk_customer_id foreign key(customer_id) references customers(customer_id)
on delete set null;
delete from customers where customer_id = 4;
select * from transactions; -- replaced with null
select * from customers;
insert into customers values(4, "Samay", "Gandhi", 2, "sg@gmail.com");
alter table transactions drop foreign key fk_customer_id;
alter table transactions add constraint fk_customer_id foreign key(customer_id) references customers(customer_id)
on delete cascade;
update transactions set customer_id = 4 where transaction_id = 1005;
delete from customers where customer_id = 4;
select * from transactions; -- row deleted
select * from customers;