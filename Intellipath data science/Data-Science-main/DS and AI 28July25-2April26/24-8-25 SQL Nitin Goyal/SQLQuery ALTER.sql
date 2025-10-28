--ALTER

use paytm

select * from employee

alter table employee add country varchar(255)

select * from employee

alter table employee add email varchar(255), phone bigint, Pancard varchar(255)

select * from employee

select id, pancard, email, phone, age, name, country, city , department, salary from employee

alter table employee drop column pancard

select * from employee

alter table employee drop column email, phone

select * from employee

update employee set country = 'India'

select * from employee