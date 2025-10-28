--OPERATORS & CLAUSES

Use paytm

select * from employee

select salary from employee

select sum(salary) from employee

select sum(salary) as Total_salary from employee


--Group By

select sum(salary) as Total_salary from employee

select department, sum(salary) as Total_salary from employee group by department

select gender, sum(salary) as total from employee group by gender

select department, gender, sum(salary) as Total_salary from employee group by
department, gender

select department, gender, sum(salary) as Total_salary from employee group by
department, gender order by department

select department, gender, count(gender) from employee group by department, gender