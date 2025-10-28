--DEFAULT

use paytm

select * from employee

alter table employee add constraint Df_c DEFAULT 'India' for country

select * from employee

insert into employee (id, name, age, gender, department) values
(18, 'Pooja', 36, 'Female', 'HR')

select * from employee

insert into employee values (19, 'Joseph', 26, 'Male', 51000, 'IT', 'Aukland', 'New Zealand')

select * from employee