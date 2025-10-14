use kumudham;
show tables;
create table employee(e_id int primary key auto_increment, ename varchar(20), job_desc varchar(20), salary int);
desc employee;
insert into employee(ename,job_desc,salary) values('Ayish','Manager',200000);
insert into employee(ename,job_desc,salary) values('Afis','HR',50000);
insert into employee(ename,job_desc,salary) values('Bibu','Admin',300000);
insert into employee(ename,job_desc,salary) values('Crish','CEO',800000);
insert into employee(ename,job_desc,salary) values('Krish','Developer',400000);
insert into employee(ename,job_desc,salary) values('Surya','Developer',400000);
insert into employee(ename,job_desc,salary) values('Reo','HR',500000);
insert into employee(ename,job_desc,salary,br_id) values('Prathu','Manager',200000,2);
insert into employee(ename,job_desc,salary,br_id) values('Sri','HR',500000,9);
insert into employee(ename,job_desc,salary,br_id) values('Dev','HR',500000,7);
select * from employee;
delete from employee where ename='Ayish';

-- update command--
update employee set br_id=1 where ename='Krish';
update employee set br_id=2 where ename='Ayish';
update employee set br_id=3 where ename='Bibu';
update employee set br_id=4 where ename='Crish';
update employee set br_id=3 where ename='Surya';
update employee set br_id=2 where ename='Afis';
-- update employee set br_id=7 where ename='Reo';-
update employee set ename='Ken' where salary=800000;

-- order by command--
select * from employee order by salary;

-- Questions--
-- 1st Ques--
select * from employee order by ename;

-- 2nd Ques--
select * from employee order by salary desc limit 3;

-- 3rd Ques--
select * from employee where job_desc='Manager';

-- 4th Ques--
select * from employee where ename like 'A%';

-- 5th Ques--
select max(salary) from employee;
select min(salary) from employee;
select * from employee where salary = ( select max(salary) from employee);
select * from employee where salary = ( select min(salary) from employee);

-- 6th Ques--
select job_desc, count(*) as count from employee group by job_desc;

-- 7th Ques--
select job_desc, count(ename) as count from employee group by job_desc having count<4 order by job_desc; 