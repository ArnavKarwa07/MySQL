select * from employees;
insert into employees values
(01,"Arnav","Karwa",5.50,"2024-01-01"),
(02,"Anagha","Karwa",15.50,"2023-01-01"),
(03,"Abha","Karwa",25.50,"2022-01-01"),
(04,"Anand","Karwa",35.50,"2021-01-01")
;
select * from employees;
-- insert into employees values
-- (5,"John","Doe");
-- -- above will give error since no. of columns do not match
insert into employees(employee_id,first_name,last_name) values
(5,"John","Doe");
select * from employees;