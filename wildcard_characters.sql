-- Wildcard characters % _
-- Substitute characters in a string
select * from employees;
select * from employees where first_name like "a%";
-- names that begin with letter A
select * from employees where first_name like "ar%";
select * from employees where first_name like "%a";
-- end with A
select * from employees where hire_date like "2023%";
select * from employees where job like "_ook";
-- 1 blank then ook
select * from employees where job like "_oo_";
select * from employees where hire_date like "____-01-__";
select * from employees where job like "_a%";
-- 2nd letter A and then onwards