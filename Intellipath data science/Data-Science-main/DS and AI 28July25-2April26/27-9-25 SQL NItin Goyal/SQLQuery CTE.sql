--CTE

Use Paytm

select * from employee

select * from employee where name = 'nandni'

delete top(5) from employee where name = 'nandni'

select * from employee

insert into employee values (26, 'John', 29, 'Male', 54000, 'IT', 'Seattle', 'USA'),
(27, 'Mike', 32, 'Male', 34000, 'IT', 'New York', 'USA'), 
(28, 'Kenny', 34, 'Male', 28000, 'HR', 'London', 'England')

insert into employee ( id, name, age) values (29, 'Clyde', 45), (30, 'Searra', 26),
(31, 'Doma', 33)

select * from employee

select *, row_number() over (partition by id order by id ) as Id_no from employee

with Lion as
(select *, row_number() over (partition by id order by id ) as Id_no from employee)
delete from lion where id_no > 1

select * from employee

select *, row_number() over (partition by age order by age) as age_no from employee

