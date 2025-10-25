--Operators & clauses

use Paytm

select * from employee

--Intersect

select * from employee where gender = 'Female'
INTERSECT
select * from employee where department = 'HR'

--UNION

select * from employee where gender = 'female'
union
select * from employee where department = 'HR'

--UNION ALL

select * from employee where gender = 'female'
union All
select * from employee where department = 'HR'


--Except (a-b)

SELECT * from employee where gender = 'female'
EXCEPT
select * from employee where department = 'HR'