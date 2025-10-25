--Foreign key

use paytm

select * from employee  --(Primary key on ID column)

select * from project

alter table project add constraint For_key Foreign key (PID) references employee(id)

insert into project values (21, 'Hersey', 'Java', 7778)

select * from employee

insert into employee values (21, 'Jaya', 25, 'Female', 54000, 'HR', 'Pune', 'India')

insert into project values (21, 'Hersey', 'Java', 7778)

select * from project 

delete from employee where id = 15

delete from project where pid = 15

delete from employee where id = 15

alter table employee drop constraint pri_id

alter table project drop constraint for_key

alter table employee drop constraint pri_id