set autocommit = 0;
commit;
-- commit creates a savepoint
select * from employees;
delete from employees;
select * from employees;
rollback;
select * from employees;
set autocommit = 1;