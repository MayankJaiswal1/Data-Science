--Triggers (special autoexecuted commands)

use paytm

select *from employee

/* 1. After Trigger  */
--Databases>> Paytm >> dbo.employee >> triggers >> tr_up
create trigger tr_up on employee
after update 
as begin
print 'Your data has been updated'
end

update employee set age = 36 where name = 'Amit'
select *from employee

create trigger t_in_del on employee
after insert, delete
as begin
print 'Your row has been inserted or deleted'
end

delete from employee where id = 22
select *from employee

insert into employee values (23, 'Jagdish', 35, 'Male', 54000, 'HR', 'Shimla', 'India')
select *from employee

drop trigger tr_up

drop trigger t_in_del


/* 2. Instead of */ --restrict the update to happen
create trigger trig_up on employee
instead of update 
as begin 
print 'You dont have permission to update any data'
end

select *from employee

update employee set salary = 47000 where name = 'Anjali'
select *from employee


--Disable a trigger
alter table employee disable trigger trig_up

update employee set salary = 47000 where name = 'Anjali'
select *from employee

alter table employee enable trigger trig_up


create trigger trigg_del on employee
instead of delete 
as begin
print 'You cannot delete any data from employee'
end

select *from employee

delete from employee where department = 'IT'
select *from employee

drop trigger trig_up
drop trigger trigg_del

--Note : if after trigger and instead of both are used then instead of will be executed becoz its a command and after trigges is just the message
---------------------------------------------------------------------------------------------------

/* Transactions in SQL */
--case 1
select *from employee                                                                --in this case 3 out of 4 executed 
update employee set age = 38 where name  = 'Amit'
update employee set department = 'Accounts' where name = 'Anjali'
update employee set city = 'Jaipur' where name = 'Arun'
update employee set salary = 80000/0 where name = 'Preeti'

select *from employee

--case 2
begin try                                                                         --here if any statement is not correct then everything will be rollback
begin transaction
update employee set age = 45 where name  = 'Jasmine'
update employee set department = 'HR' where name = 'Badal'
update employee set city = 'Jaipur' where name = 'Shivani'
update employee set salary = 80000/0 where name = 'Mani'
print 'transaction committed'
end
try begin catch                                                                    --try or catnnot come without each other
rollback transaction
print 'transaction rollback'
end catch

select *from employee

--case 3
begin try                                                              --executed successfully           
begin transaction
update employee set age = 45 where name  = 'Jasmine'
update employee set department = 'HR' where name = 'Badal'
update employee set city = 'Jaipur' where name = 'Shivani'
update employee set salary = 80000  where name = 'Mani'
print 'transaction committed'
end
try begin catch                                                                     
rollback transaction
print 'transaction rollback'
end catch

select *from employee

--------------------------------------------------------------------------------------------------------------------------------

/* Exceptional HAndling */
begin transaction salary_321                                 --display msg error
begin try
select salary/0 from employee
end try
begin catch
select error_message() as error
end catch

begin transaction salary_123                              --executed successfully
begin try
select salary from employee 
end try
begin catch
select error_message() as error
end catch

begin transaction salary_3210                                  --error as salary* is not a command
begin try
select*, salary* name as new_weekly from employee 
end try 
begin catch 
select error_message() as error
end catch

----------------------------------------------------------------------------------------------------------------------------

/*  Row_number()  */
update employee set id = 24 where name = 'Krupa'

select *, row_number() over (order by id) as Id_no from employee

select *, row_number() over (order by name) as Name_no from employee

select *, row_number() over (order by department) as dept_mo from employee

select *, row_number() over (partition by department order by department) as dept_no from employee

select *, row_number() over (partition by department order by department) as dept_no from employee where department = 'HR'

select *, row_number() over (partition by age order by age) as age1_number from employee

select *, row_number() over (partition by id order by id) as Id_no from employee

insert into employee values (25, 'Nandni', 37, 'Female', 65000, 'IT', 'Chennai', 'India')
insert into employee values (25, 'Nandni', 37, 'Female', 65000, 'IT', 'Chennai', 'India')

select *from employee

select *, row_number() over (partition by id order by id) as Id_no from employee

--write a query to select data in which same age people is moe than one
select *, row_number() over (partition by id order by id) as rownumber from employee
select *, row_number() over (partition by age order by age) as rownumber from into Row from employee 
select *from Row where rownumber > 1


----------------------------------------------------------------------------------------------------------------------------
/* CTE (Common table Expression) */

select *from employee where name = 'Nandni'

delete top(1) from employee where name = 'Nandni'

select *From employee

insert into employee values (26, 'John', 29, 'Male', 54000, 'IT', 'Seattle', 'USA'),
(27, 'Mike', 32, 'Male', 34000, 'IT', 'New York', 'USA'),
(28, 'Kenny', 34, 'Male' , 28000, 'HR', 'London', 'England')

insert into employee (id, name, age) values (29, 'Clyde', 45), (30, 'Searra', 26),
(31, 'Dona', 33)

select*from employee
select *, row_number() over (partition by id order by id) as ID_no from employee


--use CTE to delete all the duplicate values at once
with Lion as 
( select *, row_number() over (partition by id order by id) as ID_no from employee)
delete from Lion where id_no > 1

select *from employee 
--OR
WITH RankedEmployees AS (
  SELECT *, 
         ROW_NUMBER() OVER (PARTITION BY id ORDER BY id) AS rownumber
  FROM employee
)
SELECT *
FROM RankedEmployees
WHERE rownumber >= 1;


--find people with common age
select *, row_number() over (partition by age order by age) as age_no from employee

with Vinay as 
(select *, row_number() over (partition by age order by age) as age_no from employee)
select  * from Vinay where age_no  = 1

--OR

with Vinay as 
(select *, row_number() over (partition by age order by age) as age_no from employee)
select  age, count(age) from vinay group by age

-OR

WITH Vinay AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY age ORDER BY id) AS age_no FROM employee
)
SELECT *FROM Vinay WHERE age IN (SELECT age FROM Vinay GROUP BY age HAVING COUNT(*) > 1);

----------------------------------------------------------------------------------------------------------------------------------------------