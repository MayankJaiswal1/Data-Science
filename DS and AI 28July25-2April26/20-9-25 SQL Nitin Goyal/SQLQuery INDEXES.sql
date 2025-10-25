--INDEXES

use Paytm

select * from employee

select * from employee where department = 'marketing'

--Non clustered index

create index Inx_Dep on employee(department)

select * from employee where department = 'marketing'

select * from employee where city = 'delhi'

create nonclustered index in_city on employee(city)

select * from employee where city = 'delhi'

drop index employee.in_city

drop index employee.inx_dep


--Clustered index

select * from employee

alter table employee alter column id int not null

alter table employee add constraint pri_key_id Primary key(id)

select * from employee

alter table employee drop constraint pri_key_id

create clustered index inx_name on employee(name)

alter table employee add constraint pri_key_id Primary key(id)

select * from employee

drop index employee.inx_name

alter table employee drop constraint pri_key_id

alter table employee add constraint pri_key_id Primary key(id)

alter table employee drop constraint pri_key_id