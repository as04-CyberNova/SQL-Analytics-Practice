create database CompanyReport;
use CompanyReport;
create table employee_record (emp_id int, emp_name varchar(20), department varchar(20),
salary int, age int);
insert into employee_record values (1,'Aisha','IT',40000,22), (2,'Gia','HR',35000,24),
(3,'Shreshtha','IT',45000,22), (4,'Kaia','Sales',35000,24), (5,'Dia','HR',38000,25);
select * from employee_record;
select distinct department from employee_record;
select emp_name as Name, salary as Salary from employee_record;
select emp_name, salary+20000 as Updated_Salary from employee_record;
select * from employee_record where salary > 40000;
select * from employee_record where department = 'IT' and salary > 40000;
select * from employee_record where salary between 35000 and 45000;
select * from employee_record where department in ('IT','HR');
select * from employee_record where department not in ('Sales');
select * from employee_record where emp_name like 'G%';
select * from employee_record where emp_name like '____';
select * from employee_record order by salary ASC;
select * from employee_record order by salary DESC;
update employee_record set salary = 38500 where emp_name = 'Kaia';
delete from employee_record where emp_id = 5;
alter table employee_record add city varchar(20);
drop table employee_record;