--Row_number()

use paytm

select * from employee

update employee set id = 24 where name = 'Krupa'

select *, row_number() over (order by id) as Id_no from employee

select *, row_number() over (order by name) as Name_no from employee

select *, row_number() over (order by department) as dept_no from employee

select * , row_number() over ( partition by department order by department) as dept_no
from employee

select *, row_number() over ( partition by age order by age ) as age1_number from employee

select * , row_number() over ( partition by id order by id ) as Id_no from employee

insert into employee values (25, 'Nandni', 37 , 'Female', 65000, 'IT', 'Chennai', 'India')

select * from employee

select *, row_number() over ( partition by id order by id ) as Id_no from employee

