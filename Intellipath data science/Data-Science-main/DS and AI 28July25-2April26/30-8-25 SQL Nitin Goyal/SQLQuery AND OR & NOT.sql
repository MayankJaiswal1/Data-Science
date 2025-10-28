--Operators & clauses

use paytm

select * from employee

--AND

select * from employee where gender = 'male' and department = 'IT'


select * from employee where department = 'IT' and city = 'Delhi'

select table_name from INFORMATION_SCHEMA.TABLES  --( to get list of tables)


--OR

select * from employee where department = 'IT' or city = 'delhi'

select * from employee where gender = 'male' or department = 'IT'


--NOT

select * from employee where department != 'IT'

select * from employee where department <> 'IT'

select * from employee where NOT department = 'IT'

Select * from employee where  ( gender = 'male' and department = 'IT' )
or (department = 'HR' and Gender = 'female')