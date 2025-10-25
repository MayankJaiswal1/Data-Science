--VIEWS

select * from employee

create view View_m
as
select * from employee where gender = 'male'

select * from View_m

insert into view_m values (22, 'Manjeet', 40, 'Male', 56000, 'Marketing', 'Amritsar', 'India')

select * from View_m

select * from employee

delete from view_m where name = 'joseph'

insert into view_m values (23, 'Krupa', 35, 'Female', 48000, 'HR', 'Chennai', 'India')

select * from View_m

select * from employee

create view vi_f
as
select id, name, age, gender, city, country from employee

select * from vi_f


