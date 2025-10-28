--Having Clause (works only with group by clause)

use paytm 

select *from employee

select department , sum(salary) as Total_salary from employee group by department having department in ('Accounts' , 'HR')

select department , gender , sum(salary) as Total_salary from employee where gender = 'male' group by department , gender having department in ('Accounts' , 'IT' , 'HR')

select department , gender , sum(salary) as Total_salary from employee where gender = 'male' group by department , gender having department in ('Accounts' , 'IT' , 'HR') order by department desc



--Constraints
--Rules that imposted on column for reliability of data types

insert into employee (name , age , gender ,salary, department ) values('Geeta' , 56 , 'Female' , 87000, 'Accounts')
select *from employee


--NOT NULL (imposed on only column not on whole table)

alter table employee alter column id int not null

update employee set id = 15 where name = 'Geeta'

sp_help 'employee'

insert into employee (name , age , gender ,salary, department ) values ('Mansi' , 29 , 'female' , 56000, 'IT')
select *from employee

update employee set id = null where id = 2

alter table employee alter column id int null

sp_help 'employee'



--CHECK

insert into employee values (16, 'Tanuj', 7 , 'Male', 52000, 'Accounts' ,'Chandigarh', 'India')
select *from employee

alter table employee add constraints Ch_age CHECK (age between 22 and 60)

update employee set age = 37 where name = 'Tanuj'
select *from employee

alter table employee add constraint CH_age CHECK (age between 22 and 60)
select *from employee

delete top(1) from employee where name = 'Tanuj'

sp_help 'employee'

alter table employee drop constraint CH_age   --to drop the constraints

--------------------------------------
select distinct department from employee

alter table employee add constraint c_dep CHECK (department in ('Accounts' , 'Marketing' , 'IT' , 'HR'))

sp_help 'employee'

insert into employee values (17, 'James' , 27 , 'Male', 35000 , 'Banking' , 'San Jose ' , 'USA')

alter table employee drop constraint c_dep

insert into employee values (17, 'James' , 27 , 'Male', 35000 , 'Banking' , 'San Jose ' , 'USA')
------------------------


--Add constraint while creating table

create table school(SId int not null, Name varchar(255) not null, Marks int, sports varchar(255), constraint chk_m CHECK (marks >=20))

select *from school

sp_help 'school'

insert into school values (1, 'John' , 89 , 'Baseball' ) ,
(2, 'Mike ' , 78 , 'Hockey' )

insert into school values (3, 'Clyde' , 19 , 'Baseball')  --verified that constraint is added


--Practical on constraint

create table university(UID int not null, Name varchar(255) , Course varchar(255), Subject varchar(255), constraint chk_course Check (Course in ('BBA', 'B.TECH','BCA', 'MBA')))

select *from university

sp_help university

insert into university values(1,'Amit','BBA','Accounts'), (2,'Priya','B.TECH','Electronics') , (3, 'Anjali','BCA','Commerce'), 
(4, 'Hema', 'MBA', 'Finance'), (5, 'Vini' , 'BBA' , 'Accounts'), (6,'Upasana','BCA','Python'), (7, 'Garima', 'MBA' , 'Finace')
select *from university







