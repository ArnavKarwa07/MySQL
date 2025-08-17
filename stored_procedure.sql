-- stored procedure
select * from customers;
delimiter $$
create procedure get_customers ()
Begin
select * from customers;
End $$
delimiter ;
call get_customers();
drop procedure get_customers;

delimiter !
create procedure find_customer(in id int)
begin
select * from customers where customer_id = id;
end!
delimiter ;
call find_customer(2);
drop procedure find_customer;

delimiter !
create procedure find_customer(in fname varchar(20), in lname varchar(20))
begin
select * from customers where first_name = fname and last_name = lname;
end !
delimiter ;
call find_customer("Arnav","Karwa");
drop procedure find_customer;