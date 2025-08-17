create table transactions
(transaction_id int primary key auto_increment, amount decimal(5,2));
select * from transactions;
insert into transactions (amount) values(4.99);
insert into transactions (amount) values(5.99);
insert into transactions (amount) values(1.00);
select * from transactions;
alter table transactions auto_increment = 100;
-- delete from transactions;
select * from transactions;
insert into transactions (amount) values(4.99);
insert into transactions (amount) values(5.99);
insert into transactions (amount) values(1.00);
select * from transactions;
drop table transactions;