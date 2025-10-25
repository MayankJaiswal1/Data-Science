--Primary Key

use paytm

select * from employee

alter table employee alter column id int not null

alter table employee add constraint Pri_id Primary key(id)

select * from employee

alter table employee drop constraint pri_id

alter table employee alter column name varchar(255) not null

alter table employee add constraint pri_name primary key(name)

select * from employee

alter table employee drop constraint pri_name

alter table employee add constraint Pri_id Primary key(id)

select * from employee