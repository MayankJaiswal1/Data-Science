--CHECK

use paytm

select * from employee

insert into employee values (16, 'Tanuj', 7, 'Male', 52000, 'Accounts', 'Chandigarh', 'India')

select * from employee

alter table employee add constraint Ch_age CHECK (age between 22 and 60)

update employee set age = 37 where name = 'Tanuj'

select * from employee

alter table employee add constraint Ch_age CHECK (age between 22 and 60)
sp_help 'employee'

alter table employee drop constraint ch_age

select distinct department from employee

alter table employee add constraint c_dep CHECK (department in ('Accounts', 'Marketing',
'IT', 'HR'))

sp_help 'employee'

insert into employee values (17, 'James', 27, 'Male', 35000, 'Banking', 'San Jose', 'USA')

alter table employee drop constraint c_dep

insert into employee values (17, 'James', 27, 'Male', 35000, 'Banking', 'San Jose', 'USA')

select * from employee