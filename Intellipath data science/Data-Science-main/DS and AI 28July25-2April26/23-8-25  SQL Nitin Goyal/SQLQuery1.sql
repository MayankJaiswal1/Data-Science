--Create database 

create database Paytm


--Use database

use paytm


--Create a new table 

create table Employee
(id int, Name varchar(255), age int, Gender varchar(255), salary int, department varchar(255), city varchar(255))

select * from employee


--Insert 

insert into employee values(1, 'Amit', 32, 'Male', 56000, 'IT', 'Delhi')

select * from employee

insert into employee values (2, 'Anjali', 25, 'Female', 30000, 'HR','Mumbai'),
(3, 'Arun', 30 , 'Male', 45000 , 'MArketing' , 'Pune'),
(4, 'Preeti' , 34 , 'Female' , 50000, 'Accounts', 'Surat'),
(5, 'Jasmine' , 40 , 'Female' , 80000, 'HR', 'Lucknow'),
(6, 'Badal', 39, 'Male', 78000, 'IT', 'Delhi'),
(7, 'Rohan', 45, 'Male', 98000, 'HR', 'Pune'),
(8, 'Shivani', 40, 'Female' , 60000, 'Accounts', 'Chennai'),
(9, 'Mani', 37, 'Female', 45000, 'Marketing', 'Chandigarh'),
(10, 'Prince', 25, 'Male', 56000, 'IT', 'Jaipur')

select *from employee



insert into employee (id, name, gender,city) values
(11,'Saurav', 'Male', 'Dehradun'), (12, 'Deepika', 'Female', 'Shimla')

insert into employee (id, name, gender,city) values
(13, 'Parul', 'Female', 'Kolkata')

select *from employee



--SELECT
--no case sensentive, any order,and duplicate to 

select id, name, age, gender from employee

select city, name, id, gender, salary, department, department from employee



--Where (to select particular)

select * from employee

select * from employee where gender = 'male'

select * from employee where department = 'HR'

select * from employee where name = 'Anjali'

select * from employee where id = 7

select 9 from employee where name = 'Anjali'



--TOP

select * from employee

select top(5) * from employee

select top(7) * from employee

select top(4) id , name from employee



--Distinct(just select unique value not delete duplicate values) (it is not function its just a clause)

select *from employee

insert into employee values(14, 'Himanshu', 44, 'Male', 69000, 'Marketing', 'Ajmer')

select *from employee
select distinct * from employee
select *from employee
select name from employee
select distinct name from employee



--UPDATE

select *from employee

update employee set age = 33 where name = 'amit'
select*from employee

update employee set city = 'Bhopal' where id = 5
select *from employee

update employee set department = 'HR' where department is null
select *from employee
--(in update command data updated permantely & after set wse is null not ==null)

update employee set city = null where id = 13
--set parul city to null
select *from employee

select *from employee
