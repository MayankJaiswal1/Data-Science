--UNIQUE KEY

use Paytm

select * from employee

insert into Employee values (20, 'Anshika', 38, 'Female', 53000, 'Accounts', 'Pune', 'India')

select * from employee

alter table employee add constraint uni_id UNIQUE (id)

delete top(1) from employee where id = 20

select * from employee

alter table employee add constraint uni_id UNIQUE (id)

update employee set id = 5 where id = 2

insert into employee values (2, 'John', 31, 'Male', 45000, 'HR', 'Moscow', 'Russia')

sp_help 'employee'

alter table employee drop constraint uni_id