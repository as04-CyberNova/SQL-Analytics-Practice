create database HealthCareNova;
use HealthCareNova;

create table Employees (
  id varchar(30) not null,
  name varchar(30) not null,
  age int check (age > 18),
  dept varchar(30) default 'General',
  salary numeric check (salary > 20000),
  primary key (id, name)
);

insert into Employees values 
('E001', 'Raman', 23, 'Nurse', 22000),
('E002', 'Supriya', 22, 'Nurse', 21000),
('E003', 'Shivi', 25, 'Doctor', 32000),
('E004', 'Suman', 24, 'Attendant', 23000),
('E005', 'Jayesh', 23, 'Attendant', 24000),
('E006', 'Sudhir', 25, 'Doctor', 36000);

select * from Employees;

select * from Employees where salary between 22000 and 30000;

select * from Employees where dept in ('Doctor','Nurse');
select * from Employees where dept not in ('Doctor','Nurse');

select * from Employees where not age < 24;

select name as StaffName, dept as Department from Employees;

select distinct dept from Employees;

select * from Employees order by salary asc;
select * from Employees order by salary desc;

select * from Employees where name like 'S%';

select count(*) as TotalEmployees from Employees;
select sum(salary) as TotalSalary from Employees;
select avg(salary) as AvgSalary from Employees;
select min(salary) as MinSalary, max(salary) as MaxSalary from Employees;
select dept, avg(salary) as AvgDeptSalary from Employees group by dept;

select top 3 * from Employees order by salary desc;

truncate table Employees;

drop table Employees;