--Operators & clauses

use paytm

select * from employee


--AND 

select *from employee where gender = 'male' and department = 'IT'

select *from employee where department = 'IT' and city = 'Delhi' and gender = 'male'

--Note: To get list of Tables
select table_name from INFORMATION_SCHEMA.TABLES


--OR 

select *from employee where department = 'IT' or city = 'delhi'

select *from employee where gender = 'male' or department = 'IT'


--NOT

select *from employee where department !='IT'

select *from Employee where department <> 'IT'

select *from employee where NOT department = 'IT'


--Using multiple operators

select *from employee where ( gender = 'male' and department = 'IT' ) or (department = 'HR' and gender = 'female' )

--Note - we cannot use operators for multiple tables




--Intersect

select *from employee where Gender = 'female'
INTERSECT
select *from employee where department = 'HR' 

select *from employee where gender = 'female' and department='HR'

--Note : ANd and INTERSECT is similar but in case of INTERSECT with multiple tables and queries just datatypes and columns must be same whlie n AND only works with one table and similar columns


--UNION 

select *from employee where gender = 'female'
UNION
select *from employee where department = 'HR'

select *from employee where gender = 'female' or  department = 'HR'



--UNION ALL (gives both values can be duplicate also combination of both)

select *from employee where gender = 'female'
UNION ALL
select *from employee where department = 'HR'



--Except (a-b)

select *from employee where gender = 'female'
Except
select *from employee where department= 'HR'
--ie all the females who are not from HR department




--less than & less than equal to 

select *from employee where age < 30  --30 not included
select *from employee where age <= 30 --30 included


--greater than and greater than equal to

select *from employee where salary > 70000
select *from employee where salary >= 70000



--IN

select *from employee 

select *from employee where id = 6

select *from employee where id in (1,2,3,4,5,8,7)

select *from employee where name in ('amit', 'Preeti', 'Shivani')

select *from employee where department in ('IT', 'Accounts')

select *from employee where department not in ('IT', 'Accounts')



--Like operator (wildcard) (use for searching)

select *from employee where name like 'a%' --first letter is a

select *from employee where name like '%a'  -- last letter is a

select *from employee where name like '_a%'  -- 2 letter is a 

select *from employee where name like '%a_'  -- 2nd last letter is a 

select *from employee where name like '__i%'  -- 3rd letter is i

select *from employee where name like '%a%'  --all the person having a 

select *from employee where name like '%ni%'  --ends with ni

select *from employee where age like '2%'  --have 2 at start 



--Sorting 
--ORDER BY 

select *from employee order by name --(by default ascending)

select *from employee order by name desc

select *from employee order by age

select *from employee order by department

select *from employee order by department desc 

select *from employee order by department , age 

select *from employee order by department , age desc

select *from employee order by department desc , age desc

update employee set department = 'marketing' where id = 3


--between

select *from employee where age between 33 and 40  -- including 33 and 40

select *from employee where age between 33 and 40 order by age

select *from employee where salary between 60000 and 76000

select *from employee where salary between 60000 and 76000 order by salary desc

select *from employee where age between 33 and 40 order by age desc

select *from employee order by name 

select *from employee where name between 'Badal' and 'Parul'

select *from employee where name between 'Badal' and 'Parul' order by name



select salary from employee

select sum(salary) from employee

select sum(salary) as Total_salary from employee



--Group By

select sum(salary) as Total_salary from employee  --Total_salary is alias

select department, sum(salary) as Total_salary from employee group by department

select gender , sum(salary) as total from employee group by gender

select department , gender , sum(salary) as Total from employee group by department , gender

select department , gender , sum(salary) as Total_salary from employee group by department , gender

select department , gender , sum(salary) as Total_salary from employee group by department , gender order by department

select department, gender, count(gender) from employee group by department , gender 

update employee set department = 'Marketing' where department = 'marketing'






