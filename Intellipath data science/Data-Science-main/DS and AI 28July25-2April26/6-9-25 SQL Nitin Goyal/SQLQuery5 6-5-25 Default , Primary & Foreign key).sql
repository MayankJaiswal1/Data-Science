--Default 

use paytm

select *from employee

alter table employee add constraint Df_c DEFAULT 'India' for country   --(comma put and add more constraint, how to  remove default)

select *from employee

insert into employee (id, name, age, gender, department) values 
(18, 'Pooja', 36, 'Female', 'HR')
select *from employee

insert into employee values (19, 'Joseph', 26, 'Male', 51000, 'IT', 'Auland', 'New Zeland')
select *from employee



--UNIQUE KEY Constraint

insert into employee values(20, 'Anshika', 38, 'Female', 53000, 'Accounts', 'Pune', 'India')
select *from employee

alter table employee add constraint uni_id UNIQUE(id)

delete top(1) from employee where id = 20
select *from employee

alter table employee add constraint uni_id UNIQUE (id)     --(adding constraint such that all id are unique and if any duplicate then 1st remove then apply the constraint then no new duplicate value will be inserted)

update employee set id = 5 where id = 2
insert into employee values(20, 'John',31,'Male', 45000, 'HR', 'Moscow','Russia')

sp_help employee

alter table employee drop constraint uni_id   --(drop the constraint of primary key)



--Primary Key (column must be not null, then put primary key ) automatically sort the data of primary key column

update employee set id = 16 where id is null
update employee set id = 21 where name = 'Mansi'
alter table employee alter column id int not null

alter table employee add constraint Pri_id Primary key(id)

select *from employee


alter table employee drop constraint pri_id 

alter table employee alter column name varchar(255) not null

alter table employee add constraint pri_name primary key(name)

select *from employee


alter table employee drop constraint pri_name 

alter table employee add constraint Pri_id Primary key(id)

select *from employee

alter table employee drop column email, phone    --(drop the column)



--Practical  2 

create table Project (PID int, Project_Name varchar(255), Technology varchar(255) , Postal int ) 
ALTER TABLE Project
ALTER COLUMN Postal INT

insert into Project (PID, Project_Name, Technology, Postal)
VALUES (1, 'Kite', 'Java', 5532) , (2, 'OLB', 'SQL', 2356) , (3, 'BBG','Azure', 4525), (4, 'Telenor', 'AWS', 8896), ( 5, 'Kalmar' , 'Devops', 7845), (6,'Otokompo', 'Python' , 4523), (7, 'Kling', 'Testing', 6523),
(8, 'Airtel' , 'Automation', 9856), (9, 'Jio', 'Powershell', 2256), (10, 'Johnson' , 'Java', 2233), (11, 'Western Union', 'SQL', 1123) , (12, 'QWERT', 'Azure', 2213), (13,'Version', 'AWS', 5546), 
(14, 'FOS', 'DevOps', 8789) , (15, 'NestII', 'SQL' , 1245)

select *from Project



--Foreign Key 

use paytm

select *from employee  --(Primary key on ID)

select *from Project    --(foreign key have 15 then primary table employee must have atleat 15 pid can have more than it)

alter table project add constraint For_Key Foreign Key (PID) references employee(id)

sp_rename 'project_id' , 'PID'

insert into project values (22, 'Hersey', 'Java' , 7778) --it will not work becoz employee(parent table) dont have 22 in it so first insert 22 in employee

insert into employee values(22, 'Jaya', 25, 'Female', 52000, 'HR', 'Pune', 'India')
insert into project values (22, 'Hersey', 'Java' , 7778)
select *from employee   
select *from Project

delete top(1) from project where pid = 22


--cannot delete from parent table unless first the foreign key table data is deleted
delete from project where pid = 22
delete from employee where id = 22
select *from employee   
select *from Project
--Note- primary keyy cant have duplicate or nul values but foreign key can have duplicate and null values also 

alter table employee drop constraint pri_id  --not work becoz have dependency so 1st drop foreign key then drop primary key

alter table project drop constraint for_key
alter table employee drop constraint pri_id

select *from employee order by id 

