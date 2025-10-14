use Kumudham;
show tables;
select * from employee;
drop table employee;
desc employee;
-- Functions--
select avg(salary) from employee;
select avg(salary) from employee where job_desc='HR';
select ucase(ename) from employee where salary=400000;
select sum(salary) from employee;
select char_length(ename) from employee where job_desc='developer';
select job_desc,concat("Rs.",salary) from employee;

alter table employee add column br_id int;
create table branch(br_id int primary key, br_name varchar(20), address varchar(20));
desc branch;
insert into branch(br_id,br_name,address) values(1,'Mumbai','Right street'),(2,'Delhi','Left street'),(3,'UP','Gandhi street'),(4,'UP','Nehru street');
select * from branch;
drop table branch;

-- union --
select job_desc from employee
union all 
select br_name from branch;

-- views--
create view E_view as select * from employee;
create view Emp_view as select ename,job_desc from employee;
select * from E_view;
select * from Emp_view;
show full tables where table_type like "%VIEW"; 
drop view E_view;

truncate employee;
-- foreign key--
create table employee(e_id int primary key auto_increment, ename varchar(20), job_desc varchar(20), salary int, br_id int,constraint fr_key foreign key(br_id) references branch(br_id));

-- joins--
select e.ename,e.job_desc,b.br_id,b.br_name from employee e inner join branch b on e.br_id=b.br_id order by e_id; 
select e.ename,e.job_desc,b.br_id,b.br_name from employee e right join branch b on e.br_id=b.br_id order by e_id;
select e.ename,e.job_desc,b.br_id,b.br_name from employee e left join branch b on e.br_id=b.br_id order by e_id;
select e.ename,e.job_desc,b.br_id,b.br_name from employee e cross join branch b on e.br_id=b.br_id order by e_id;