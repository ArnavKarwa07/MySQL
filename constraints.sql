-- unique constraint
-- create table products (
-- 	product_id int,
--  product_name varchar(50) unique,
-- 	price decimal(5,2)
-- );
-- -- alter table products add constraint unique(product_name);
-- select * from products;
-- insert into products values 
-- (100,"burger",150.50),
-- (101,"fries",90.50),
-- (102,"soda",100.00),
-- (103,"ice-cream",50.00);
-- -- (104,"fries",100.50);
-- select * from products;

-- not null constraint
-- alter table products modify price decimal (5,2) not null;
-- select * from products;
-- insert into products values (104,"cookie",NULL); -- error 

-- check constraint
-- if done while creating table
-- create table ...(... constraint check_name check (condition));
-- select * from employees;
-- alter table employees add constraint chk_hourly_pay check (hourly_pay > 5.00);
-- select * from employees;
-- -- insert into employees values (5, "John", "Doe", 4.99, "2025-01-01");
-- -- Error Code: 3819. Check constraint 'chk_hourly_pay' is violated.
-- alter table employees drop check chk_hourly_pay;

-- default constraint
-- select * from products;
-- alter table products alter price set default 0;
-- insert into products(product_id, product_name) values 
-- (104, "straw"),
-- (105, "napkin"),
-- (106, "fork"),
-- (107, "spoon");
-- select * from products;
-- create table transactions
-- ( transaction_id int, amount decimal(5,2), transaction_date datetime default NOW());
-- select * from transactions;
-- insert into transactions(transaction_id, amount) values
-- (1, 50.00), (2, 199.99);
-- select * from transactions;
-- drop table transactions;

-- primary key constraint -- need to be unique and not null
-- create table transactions(transaction_id int primary key, amount decimal(5,2));
-- -- alter table transactions add constraint primary key(transaction_id);
-- select * from transactions;
-- insert into transactions values (100, 10.01);
-- insert into transactions values (101, 50.99);
-- -- insert into transactions values (101, 100.01);
-- -- Error Code: 1062. Duplicate entry '101' for key 'transactions.PRIMARY'
-- drop table transactions;

-- foreign key constraint
-- create table customers
-- (customer_id int primary key AUTO_INCREMENT,
--  first_name varchar(20),
--  last_name varchar(20));
--  select * from customers;
--  insert into customers (first_name, last_name) values 
--  ("Arnav", "Karwa"), 
--  ("John", "Doe"), 
-- ("Will", "Smith");
-- select * from customers;

-- create table transactions
-- (transaction_id int primary key auto_increment,
-- amount decimal (5,2),
-- customer_id int, 
-- foreign key(customer_id) references customers(customer_id));
-- select * from transactions;

-- alter table transactions drop foreign key transactions_ibfk_1;
-- alter table transactions add constraint fk_customer_id foreign key(customer_id) references customers(customer_id);
-- alter table transactions AUTO_INCREMENT = 1000;

-- insert into transactions(amount, customer_id) values 
-- (4.99, 3), (34.56, 1), (44.99, 3), (54.86, 2);
-- select * from transactions;

-- delete from customers where customer_id = 3;
-- Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails (`sqlcourse`.`transactions`, CONSTRAINT `fk_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`))
