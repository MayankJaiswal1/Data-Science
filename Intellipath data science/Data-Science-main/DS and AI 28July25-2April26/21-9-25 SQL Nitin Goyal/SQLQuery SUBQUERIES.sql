--SUBQUERIES

use paytm

select * from employee

--Find the highest salary

select max(salary) as Highest_salary from employee

--Find the second highest salary

select max(salary) from employee where salary < (select max(salary) from employee)

select max(salary) from employee where salary < (98000)


--Find the third highest salary 

select max(salary) from employee where salary <
(select max(salary) from employee where salary <
(select max(salary) from employee ))

--Find the fourth highest salary

select max(salary) from employee where salary <
(select max(salary) from employee where salary <
(select max(salary) from employee where salary <
(select max(salary) from employee )))


--Find the Nth salary

select * from employee

select salary from employee

select top(10) salary from employee

select top(10) salary from employee order by salary desc

select distinct top(10) salary from employee order by salary desc

select min(salary) from employee where salary in 
(select distinct top(10) salary from employee order by salary desc)

select min(salary) from employee where salary in 
(select distinct top(12) salary from employee order by salary desc)

SELECT * FROM EMPLOYEE WHERE SALARY = (select min(salary) from employee where salary in 
(select distinct top(10) salary from employee order by salary desc))
