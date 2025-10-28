--Cloning of table

use paytm
select*from employee

select *into Emp from employee
--cloning of employee to emp new table 
select *from emp

select * into empm from employee where gender = 'male'
select * from empm

select id, name, city, department into empc from employee
select * from empc



--Delete

select *from emp

delete from emp where name = 'Mani'
select * from emp

delete from emp where gender = 'Female'
select * from emp

select *from emp where name = 'Himanshu'
delete top(1) from emp where name = 'Himanshu'
select *from emp

insert into emp values ( 14, 'Himanshu' , 44, 'Male', 69000, 'MArketing', 'Ajmer')
select *from emp

delete top(1) from employee where name = 'Himanshu'
--if 3 duplicate then delete for top(2) ie one less
select *from employee

--if multiple duplicate then
--with Lion as (select*,row_number() over(partion by id ) as Rownumber from employee) delete from lion where rownumber > 1



--Truncate (clear whole table only str left)

select* from emp
truncate table emp
select *from emp

select *from empm
truncate table empm
select *from empm



--Drop (drop the object)

select *from emp
drop table emp

select *from empc
drop table empc
--select *from empc  (erroe as table is drop)

--Drop database
create database Elephant
drop database Elephant





--ALTER (change the structure of the table)

select *from employee

alter table employee add country varchar(255)
select *from employee

alter table employee add email varchar(255), phone bigint, Pancard varchar(255)
select *from employee

select id, pancard, email, phone, age , name, country , city, department, salary from employee

alter table employee drop column pancard
select *from employee

alter table employee drop column email, phone 
select *from employee

update employee set country = 'India'
select *from employee



--ALIAS (sudo displaying with other name)
select *from employee
select id, name, age, salary, department, city from employee
select id, name as FirstName, age, salary as Earnig, department as Domain, city from employee
select *from employee



--RENAME A COLUMN (permanent change on column) caution that should not have any other dependencies 

select *from employee
sp_help 'employee'

sp-rename 'employee.name' , 'FirstName'
select *from employee

sp_rename 'employee.salary', 'Earnings'
select*from employee

sp_rename 'employee.firstname', 'Name'
sp_rename 'employee.Earnings', 'Salary'

select *from employee



--Temp Tables
--all tables starting with #symbol are temp tables
use table patym 

create table #school
(Sid int, name varchar(255), class int, sports varchar(255))

insert into #school values (1, 'John', 10, 'Baseball'), (2, 'Andrea', 11, 'Badminton')
select *from #school
--you can see it tempdb>Tables>Temporary Tables>dbo.#school

/* All the tables starting with # symbol are temp tables.
The temp tables are stored in system databass in tempdb inside temporary tables folder.
When we close the active session the temp tables are automatically dropped */

select * into #lotus from employee

select *from #lotus

select *into cactus from #lotus
select*from cactus 
/* We can use temp table data to ctrate new rable that is permenant*/



--Change the datatypes

sp_help 'employee'

alter table employee alter column id varchar(255)
sp_help 'employee'

alter table employee alter column id int
sp_help 'employee'

--Char and varchar difference is that ki varchar get min value like nitin 5bytes while char always take 255 bytes so thats why its recommended 