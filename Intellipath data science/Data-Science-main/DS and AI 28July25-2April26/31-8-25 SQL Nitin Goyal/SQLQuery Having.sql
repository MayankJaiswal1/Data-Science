--Having

use paytm

select * from employee

select department , sum(salary) as Total_salary from employee group by
department having department in ('Accounts', 'HR')


SELECT department, gender, sum(salary) as Total_salary from employee where gender = 'male'
group by department, gender having department in ( 'IT', 'HR') order by department desc