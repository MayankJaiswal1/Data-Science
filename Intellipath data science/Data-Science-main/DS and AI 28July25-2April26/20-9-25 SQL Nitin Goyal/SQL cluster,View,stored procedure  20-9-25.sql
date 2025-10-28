--Indexes

use paytm
select *from employee

select *from employee where department = 'marketing'

---------------------------------------------------------------------------------------------------------------------
-- Non clustered Index
-->>Database>>Paytm>>Tables>>dbo.employee>>Indexes

create index Inx_Dep on employee(department)        -- defaultly it is non clustered index
select *from employee where department = 'marketing'

select *from employee where city = 'delhi'          --normal search and search every row

create nonclustered index in_city on employee(city)   --with index it search fast for specific row
select *from employee where city = 'delhi'

drop index employee.in_city               

DROP INDEX EMPLOYEE.INX_DEP

-----------------------------------------------------------------------------------------------
--cLUSTERED INDEX
select *from employee

alter table employee alter column id int not null

--when we put primary key by default it is clustered index
--clustered index for sorting index permantently
--only one clustered index and many non clustered index

alter table employee add constraint pri_key_id Primary key(id)
select *from employee

alter table employee drop pri_key_id

create clustered index inx_name on employee(name)
select *from employee

alter table employee add constraint pri_key_id Primary key(id)  --since we have clusterd index on name so using primary key also it is nonclustered index only

alter table employee drop constraint  pri_key_id

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

--Views
--Paytm>>tables>>views>>dbo,view_M
--View is virtual table pullin data from table , it is permanent change into original table if we add or delete record in view
select *from employee

create view View_M
as 
select *from employee where gender = 'male'

select *from View_M

insert into View_M values(22, 'Manjeet', 40, 'Male', 56000, 'Marketing','Amritsar', 'India')
select *from View_M                  --change in view reflect into table also 
select *from employee

delete from View_M where name = 'Manjeet'
select *from View_M
select *from employee

insert into View_M values(23, 'Krupa', 35, 'Female', 48000, 'HR', 'Chennai', 'Indai')
select *from View_M
select *from employee

--view to hide(restrict) column
create view view_f
as
select id, name, age, gender, country from employee
select *from view_f

--sis admin has maxium ermission in sql


---------------------------------------------------------------------------------------------------------
--Stored Procedure
--set of code which is stored and reused 
-->>Table>>Programmability>Stored procedure>>dbo.hike

create Procedure Hike  
as 
select *, (salary *1.2) as Udated_salary from employee            --1.1 = 110%

exec Hike
sp_helptext 'Hike'    --check code

create Procedure Hike1
as 
select *, (salary *1.2) as Udated_salary1 from employee
exec Hike1

create Procedure Hike2
as 
select *, (salary *2.0) as Udated_salary2 from employee               --2.0= 200%
exec Hike2

select *from employee

select *from employee e inner join project p on e.id = p.pid inner join company c on p.pid = c.cid

--Create a mock salary slip for all the employees from employee, project, & company table

create procedure salary_slip
as
select e.id, e.name, (e.salary *0.2) as HRA, (e.salary * 0.3) as Income_tax, 
(e.age *18) as Professional_age, (p.postal *2) as Special_allowance, (c.count *3) as Food_allowance, 
(p.postal + c.count) as PF, (c.count *5) as LTA, (e.salary *0.1) as Bonus from employee e inner join project p 
on e.id = p.pid inner join company c on p.pid = c.cid

exec salary_slip
select *from employee e inner join project p on e.id = p.pid inner join company c on p.pid = c.cid

sp_helptext 'salary_slip'

alter procedure salary_slip
as
select e.id, e.name, (e.salary *0.2) as HRA, (e.salary * 0.3) as Income_tax, 
(e.age *20) as Professional_age, (p.postal *2) as Special_allowance, (c.count *3) as Food_allowance, 
(p.postal + c.count) as PF, (c.count *5) as LTA, (e.salary *0.1) as Bonus from employee e inner join project p 
on e.id = p.pid inner join company c on p.pid = c.cid

exec salary_slip


create procedure salary_slip_dep
@a varchar(255)                --use variable @a just to get specific record
as
select e.id, e.name,e.department, (e.salary *0.2) as HRA, (e.salary * 0.3) as Income_tax, 
(e.age *18) as Professional_age, (p.postal *2) as Special_allowance, (c.count *3) as Food_allowance, 
(p.postal + c.count) as PF, (c.count *5) as LTA, (e.salary *0.1) as Bonus from employee e inner join project p 
on e.id = p.pid inner join company c on p.pid = c.cid where e.department = @a

exec salary_slip_dep @a = 'IT'
exec salary_slip_dep @a = 'HR'

----------------------------------------------------------------------------------------------------------------------------