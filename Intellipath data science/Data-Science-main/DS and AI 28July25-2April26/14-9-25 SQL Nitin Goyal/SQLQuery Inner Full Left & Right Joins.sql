--JOINS

use paytm

select * from employee

select * from project

insert into project values (22, 'Posten', 'Azure',2256), (23, 'TextX', 'SQL', 7789),
(24, 'Nile', 'AWS', 5565), (25, 'Milo', 'Testing', 1199) 

--Inner Join

select * from employee inner join project on employee.id = project.pid

select * from employee e inner join project p on e.id = p.pid

select e.id, e.name, e.age, p.project_name, p.technology, p.postal, e.department from
employee e inner join project p on e.id = p.pid

select e.id, e.name, e.age, p.project_name, p.technology, p.postal, e.department from
employee e inner join project p on e.id = p.pid where e.department = 'IT'
ORDER BY P.Project_Name


--FULL JOIN

select * from employee e full join project p on e.id = p.pid


--LEFT JOIN

select * from employee e left join project p on e.id = p.pid

select * from employee e left join project p on e.id = p.pid where e.name = 'amit'


--Right Join

select * from employee e right join project p on e.id = p.pid