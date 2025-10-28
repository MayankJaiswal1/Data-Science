--JOIN more than 2 tables

use paytm

select * from employee

select * from project 

select * from company

select * from employee e inner join project p on e.id = p.pid inner join company c
on p.pid = c.cid

select e.id, e.name, p.project_name, p.technology, c.company_name, c.location,
e.department from employee e inner join project p on e.id = p.pid inner join 
company c on p.pid = c.cid

select e.id, e.name, p.project_name, p.technology, c.company_name, c.location,
e.department from employee e inner join project p on e.id = p.pid inner join 
company c on p.pid = c.cid where p.technology = 'SQL'

select e.id, e.name, p.project_name, p.technology, c.company_name, c.location,
e.department into emp_jo from employee e inner join project p on e.id = p.pid inner join 
company c on p.pid = c.cid

select * from emp_jo

