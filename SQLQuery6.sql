create database attendance_record
create table student_record
(Emp_id varchar(20), Emp_name varchar(20), Emp_dept varchar(20), Emp_salary numeric)
insert into student_record values ('101', 'Daniel', 'Sales', 24000),
('102', 'Alex', 'HR', 44000),
('103', 'Emilie', 'Head', 64000),
('104', 'Maria', 'Manager', 84000),
('105', 'Maryl', 'Accounts', 56000)
select * from student_record
select * from student_record where Emp_dept ='Accounts' and Emp_salary >= 50000
select * from student_record where Emp_salary >= 60000
select * from student_record where Emp_dept ='Accounts' or Emp_salary >= 30000
select Emp_id , Emp_dept from student_record where Emp_salary > 10000
select Emp_id , Emp_name , Emp_dept from student_record where Emp_salary = 24000
select * from student_record where Emp_salary != 25000
alter table student_record add Emp_age numeric
alter table student_record drop column Emp_age
update student_record set Emp_salary='32000' where Emp_id='101'
select Emp_id,Emp_name from student_record as keyword