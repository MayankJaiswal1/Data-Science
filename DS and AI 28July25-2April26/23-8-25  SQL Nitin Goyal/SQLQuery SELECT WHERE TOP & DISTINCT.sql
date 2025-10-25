--SELECT 

use paytm

select * from employee

select id , name, age, gender from employee

select city, name, id, gender, salary, department from employee


--Where

select * from employee

select * from employee where gender = 'male'

select * from employee where department = 'HR'

select * from employee where name = 'Anjali'

select * from employee where id = 7


--TOP

select * from employee

select top(5) * from employee

select top(7) * from employee

select top(4) id, name from employee


--Distinct

select * from employee

insert into employee values (14, 'Himanshu', 44, 'Male', 69000, 'Marketing', 'Ajmer')

select * from employee

select distinct * from employee

select * from employee

select name from employee

select distinct name from employee