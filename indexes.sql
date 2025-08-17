-- index
-- by applying index selecting and searching takes less time but updating takes more
select * from customers;
show indexes from customers;
create index last_name_idx on customers(last_name);
show indexes from customers;
select * from customers where last_name = "Karwa"; -- faster since lastname is an index
select * from customers where first_name = "Arnav"; -- slower
-- multi column index
create index last_name_first_name_idx on customers(last_name, first_name);
show indexes from customers;
alter table customers drop index last_name_idx;
