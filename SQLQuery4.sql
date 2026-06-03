create table Students1
(StudentId int primary key, name varchar(20), Major varchar(20))
insert into Students1 values (1, 'Amit', 'CSE'),(2, 'Rajiv', 'IT')
select * from Students1 where Major = 'IT'
select * from Students1

select Major, count(*) as Student1Count from Students1 group by Major having count(*) > 1