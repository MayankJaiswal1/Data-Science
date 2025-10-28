--Stored procedures

use paytm

select * from employee

create procedure Hike
as
select *, (salary * 1.1) as Updated_salary from employee


exec hike

sp_helptext 'hike'

alter procedure Hike  
as  
select *, (salary * 1.2) as Updated_salary from employee

exec hike

select * from employee

select * from employee e inner join project p on e.id = p.pid inner join company c on p.pid = c.cid

--Create a mock salary slip for all the employees from employee, project & company tables.

create procedure salary_slip
as
select e.id, e.name, (e.salary * 0.2) as HRA, (E.SALARY * 0.3) as Income_tax,
(e.age * 18) as Professional_tax, (p.postal * 2) as Special_allowence,
(c.count * 3) as Food_allowence, (p.postal + c.count ) as PF, 
(c.count * 5) as LTA, (e.salary * 0.1) as BONUS from employee e inner join project p
on e.id = p.pid inner join company c on p.pid = c.cid

exec salary_slip

sp_helptext 'salary_slip'

alter procedure salary_slip  
as  
select e.id, e.name, (e.salary * 0.2) as HRA, (E.SALARY * 0.3) as Income_tax,  
(e.age * 20) as Professional_tax, (p.postal * 2) as Special_allowence,  
(c.count * 3) as Food_allowence, (p.postal + c.count ) as PF,   
(c.count * 5) as LTA, (e.salary * 0.1) as BONUS from employee e inner join project p  
on e.id = p.pid inner join company c on p.pid = c.cid

exec salary_slip

create procedure salary_slip_d  
@a varchar(255)
as  
select e.id, e.name, e.department, (e.salary * 0.2) as HRA, (E.SALARY * 0.3) as Income_tax,  
(e.age * 20) as Professional_tax, (p.postal * 2) as Special_allowence,  
(c.count * 3) as Food_allowence, (p.postal + c.count ) as PF,   
(c.count * 5) as LTA, (e.salary * 0.1) as BONUS from employee e inner join project p  
on e.id = p.pid inner join company c on p.pid = c.cid where e.department = @a

exec salary_slip_d  @a = 'IT'

exec salary_slip_d  @a = 'HR'