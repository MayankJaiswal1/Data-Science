--Constraints

use paytm

select * from employee

insert into employee (name, age, gender, salary, department) values 
('Geeta', 56, 'Female', 87000, 'Accounts')

select * from employee

--NOT NULL

alter table employee alter column id int not null

select * from employee

update employee set id = 15 where name = 'Geeta'

alter table employee alter column id int not null

sp_help 'employee'

insErt into employee ( name , age, gender, salary, department ) values
('Mansi', 29, 'Female', 56000, 'IT')

update employee set id = null where id = 2

alter table employee alter column id int null

sp_help 'employee'