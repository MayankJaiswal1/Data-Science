/* Joins */
--note- use to join 2 tables

use paytm
select *from employee

select *from project

insert into project values(22, 'Posten', 'Azure', 2256), (23, 'TextX', 'SQL', 7789),
(24, 'Nile', 'AWS', 5565), (25, 'Milo', 'Testing', 1199)
select *from project

--1. Inner Join(common in two)
select *from employee inner join project on employee.id = project.pid
--OR
select *from employee e inner join project p on e.id = p.pid

select e.id, e.name, e.age, p.project_name , p.technology, p.postal, e.department from employee e inner join project p on e.id = p.pid

select e.id, e.name, e.age, p.project_name , p.technology, p.postal, e.department from employee e inner join project p on e.id = p.pid 
where e.department = 'IT'

select e.id, e.name, e.age, p.project_name , p.technology, p.postal, e.department from employee e inner join project p on e.id = p.pid 
where e.department = 'IT'
ORDER BY P.Project_Name



--2. FULL Join(Returns all the data & if any value not present then it shows NULL in that column)
--also called full outer join
select *from employee e full join project p on e.id = p.pid


--3. LEFT JOIN (ALL the table from left table and matched value from right table & if any value not present then it shows NULL in that column)
select *from employee e left join project p on e.id = p.pid

select *from employee e left join project p on e.id= p.pid where e.name = 'Amit'


--4. RIGHT JOIN (ALL the table from right table and matched value from left table & if any value not present then it shows NULL in that column)
select *from employee e right join project p on e.id = p.pid


--5. Cross Join (cartesian product) example group A match with all group b team
select *from employee  --(21 rows)
select *from project   --(19 joins)

select *from employee cross join project --(21 x 19 = 399 rows)
----------------------------------------------------------------------------------------------------------------------------------------------------------

--Practical 4
--Create Table Company 

create table Company( CID int , Company_Name varchar(255), Location varchar(255), count int)

insert into Company Values(1, 'Wipro', 'Banglore', 456), (2, 'Infosys', 'Mumbai', 123), (3, 'TCS', 'Noida', 321),
(4, 'HCL', 'Banglore', 564),       (5, 'Accenture' , 'Mumbai', 789), (6, 'TechM', 'Noida', 125),
(7, 'Meta', 'Delhi', 145),         (8, 'Netflix', 'Chennai', 563),   (9, 'Intel', 'Seattle', 256),
(10, 'Fedility', 'Banglore', 897), (11, 'Microsoft', 'Mumbai', 214), (12, 'Spice', 'Noida', 452),
(13, 'Airtel', 'Delhi', 562),      (14, 'JIO', 'Banglore', 868)

select *from company
----------------------------------------------------------------------------------------------------------------------------------

--Join more than two tables
select *from employee
select *from project
select *from Company

select *from employee e inner join project p on e.id = p.pid inner join company c on p.pid = c.cid

select e.id, e.name, p.project_name, p.technology, c.company_name, c.location, 
e.department from employee e inner join project p on e.id = p.pid inner join company c on p.pid = c.cid

select e.id, e.name, p.project_name, p.technology, c.company_name, c.location, e.department 
from employee e inner join project p on e.id = p.pid inner join company c on p.pid = c.cid where p.technology = 'SQL'

select e.id, e.name, p.project_name, p.technology, c.company_name, c.location, 
e.department into emp_jo  --clone a table (we have created a new table for output of our ans)
from employee e inner join project p on e.id = p.pid inner join company c on p.pid = c.cid
select *from emp_jo    

--------------------------------------------------------------------------------------------------------------------------------------




