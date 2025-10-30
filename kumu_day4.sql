 use kumudham;
 select user from mysql.user;
 select * from emp;
 
 -- DCL--
 
 -- create user--
 create user 'testuser'@'localhost' identified by 'password123';
 
 -- grant privilege--
 grant select on emp to 'testuser'@'localhost';
 
 -- revoke privilege--
 revoke select on emp from 'testuser'@'localhost';
 
 
 -- TCL--
 
 -- start transaction--
 start transaction;
 insert into emp values (7,'Camila',70000);
 savepoint before_update;
 update emp set sal=40000 where e_id=7;
 rollback to before_update;
 commit;