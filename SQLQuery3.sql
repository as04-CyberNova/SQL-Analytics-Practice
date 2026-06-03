create table company (emp_id varchar(20), emp_name varchar(20), 
emp_dept varchar(20), age int, salary numeric);

insert into company values('E100','Armaan','Sales', 22, 20000), ('E101','Abhay','IT', 21, 30000), 
('E102','Anurag','Manager', 23, 40000), ('E103','Abhinav','Marketing', 20, 70000), ('E104','Aakash','HR', 26, 50000), 
('E105','Abhyudaya','Accountant', 18, 80000), ('E106','Ankit','Sales', 22, 60000), ('E107','Aayush','IT', 24, 90000), 
('E108','Ansh','Marketing', 25, 99000);

select * from company

select sum(salary) as 'total salary' from company

select avg(salary) as 'average salary' from company

select max(salary) as 'highest salary' from company

select min(salary) as 'minimum salary' from company

select count(*) as 'total number of employee' from company

select max(salary) from company where salary < (select max(salary) from company)

select min(salary) from company where salary > (select min(salary) from company)

select avg(salary) from company where salary < (select avg(salary) from company)