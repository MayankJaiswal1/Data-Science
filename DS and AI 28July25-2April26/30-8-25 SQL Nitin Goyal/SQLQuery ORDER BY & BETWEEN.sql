--Operators & clauses

use Paytm

select * from employee

--Order by

select * from employee order by name 

select * from employee order by name desc

select * from employee order by age 

select * from employee order by age desc

select * from employee order by department 

select * from employee order by department  desc

select * from employee order by department, age

select * from employee order by department, age desc

select * from employee order by department desc, age desc

update employee set department = 'marketing' where id = 3


--Between

select * from employee where age between 33 and 40

select * from employee where age between 33 and 40 order by age

select * from employee where salary between 60000 and 76000

select * from employee where salary between 60000 and 76000 order by salary desc

select * from employee where age between 33 and 40 order by age desc

select * from employee order by name

select * from employee where name between 'Badal' and 'Parul'

select * from employee where name between 'Badal' and 'Parul' order by name