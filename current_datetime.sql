create table test(
mydate date,
mytime time,
mydatetime datetime
);
select * from test;
insert into test values (current_date(),current_time(),now());
insert into test values (current_date() + 1,NULL,NULL);
select * from test;

drop table test;