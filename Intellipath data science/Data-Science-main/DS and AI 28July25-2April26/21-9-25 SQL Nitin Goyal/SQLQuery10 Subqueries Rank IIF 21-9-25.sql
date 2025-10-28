--SubQueries

use paytm

select *from employee

--Find the highest salary
select max(salary) as Highest_salary from employee

--Find the second highest salary 
select max(salary) from employee where salary < (select max(salary) from employee)
select max(salary) from employee where salary < 98000

--Find the third hightest salary
select max(salary) from employee where salary <
(select max(salary) from employee where salary <
(select max(salary) from employee ))

--Find the forth highest salary
select max(salary) from employee where salary <
(select max(salary) from employee where salary <
(select max(salary) from employee where salary <
(select max(salary) from employee )))

--Find nth salary
select *from employee

select salary from employee

select top(5) salary from employee

select top(5) salary from employee order by salary desc

select distinct top(10) salary from employee order by salary desc 

select min(salary) from employee where salary in                        --generic formula for nth salary
(select distinct top(10) salary from employee order by salary desc)     --10th highest salary

--OR

SELECT TOP(5) salary FROM employee WHERE salary IS NOT NULL ORDER BY salary DESC;

select *from employee where salary = (select min(salary) from employee where salary in                         
(select distinct top(10) salary from employee order by salary desc)  )


-----------------------------------------------------------------------------------------------------------------------------------

--Rank() and dense_rank() functions
/*Use RANK() when you want to reflect position with gaps (like competition rankings).
Use DENSE_RANK() when you want continuous ranking without skipping numbers.*/

select *,rank() over (order by salary desc) as Salary_rank from employee       --over is mandatory windows function

select *, rank() over (order by age) as young_age_rank from employee

select *, dense_rank() over (order by salary desc) as salary_d_rank from employee

select *, dense_rank() over (order by age) as d_young_age_rank from employee

select *, rank() over (order by age) as young_age_rank,
dense_rank() over (order by age) as d_young_age_rank from employee

/*
OVER()	Defines the window of rows the function should look at
ORDER BY	Sorts rows within the windows
PARTITION BY	Splits rows into groups before applying the function

OVER is used with window functions like RANK(), DENSE_RANK(), ROW_NUMBER(), SUM(), AVG(), etc. It defines the window — or the set of rows — over which the function operates.
*/

SELECT name, salary, RANK() OVER (ORDER BY salary DESC) AS Rank FROM employee

--------------------------------------------------------------------------------------------------------------------------------------

--IIF()
select *, iif( salary >70000, '30% Tax Slab', '10% Tax slab') as Tax_slab from employee
                --condithion        if             then

select *, iif(department in('IT', 'HR'), 'Engineering Domain', 'Finance Domain') as Domain from employee

select *, iif( age < 35, 'Software Engineer', 'Senior Software Engineer') as Designation from employee order by age 

select *, iif(country = 'INDIA', 'Domestic', 'Foreign') as 'Nation' from Employee

select *, iif(age < 27 , 'Associate Junior Software Engineer', iif(age < 29, 'Software Engineer', 
iif(age < 30, 'Senior Software Engineer', iif(age <35, 'Technical Lead', 
iif(age < 39, 'Team Lead', iif(age < 44, 'Manager',
iif(age < 45, 'Senior Manager', 'Vice President'))))))) as Designation from employee

--OR

SELECT *,
  CASE
    WHEN age < 27 THEN 'Associate Junior Software Engineer'
    WHEN age < 29 THEN 'Software Engineer'
    WHEN age < 30 THEN 'Senior Software Engineer'
    WHEN age < 35 THEN 'Technical Lead'
    WHEN age < 39 THEN 'Team Lead'
    WHEN age < 44 THEN 'Manager'
    WHEN age < 45 THEN 'Senior Manager'
    ELSE 'Vice President'
  END AS Designation
FROM employee;


select *, iif(age < 27 , 'Associate Junior Software Engineer', iif(age < 29, 'Software Engineer', 
iif(age < 30, 'Senior Software Engineer', iif(age <35, 'Technical Lead', 
iif(age < 39, 'Team Lead', iif(age < 44, 'Manager',
iif(age < 45, 'Senior Manager', 'Vice President'))))))) as Designation  
into emp_ds from employee

select *from emp_ds

---------------------------------------------------------------------------------------------------------------------------------