--UPDATE

use paytm

select * from employee

update employee set age = 33 where name = 'amit'

select * from employee

update employee set city = 'Bhopal' where id = 5

update employee set age = 29, salary = 46000, department = 'IT' where id = 11

select * from employee

update employee set department = 'HR' where department is null

select * from employee

update employee set age = 39, salary = 76000 where id = 12
update employee set age = 37, salary = 72000 where id = 13

select * from employee

update employee set city = null where id = 13

select * from employee