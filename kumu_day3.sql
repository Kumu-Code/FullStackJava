use kumudham;
-- stored procedure--
create table emp(e_id int primary key, e_name varchar(20), sal int);
insert into emp(e_id,e_name,sal) values(1,'Ruth',50000);
insert into emp(e_id,e_name,sal) values(2,'Dand',60000);
insert into emp(e_id,e_name,sal) values(3,'Cali',70000);
insert into emp(e_id,e_name,sal) values(4,'Cami',50000);


-- select--

delimiter $$
create procedure getemp()
begin
select * from emp;
end $$
delimiter ;
call getemp();


-- insert--

delimiter //
create procedure insemp(in emp_id int, in emp_name varchar(20), in emp_sal int)
begin
insert into emp(e_id,e_name,sal) values(emp_id,emp_name,emp_sal);
end //
delimiter ;
call insemp(5,'Sia',80000);


-- update--

delimiter $$
create procedure updemp(in p_name varchar(20), in p_sal int) update emp set e_name=p_name, sal=p_sal where e_id=4; 
begin
end $$
delimiter ;
call updemp('Jack',90000);


-- sample to drop-- 

delimiter $$
create procedure samp()
begin
desc emp;
end $$
delimiter ;
call samp();

-- drop--

drop procedure samp;