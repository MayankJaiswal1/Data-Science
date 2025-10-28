--USER DEFINED FUNCTIONS

USE PAYTM

select * from employee

create function Multiply
(
@a int, 
@b int, 
@c int
)
returns int
as begin
return @a * @b * @c
end

select dbo.multiply(123, 65, 98)

select id,  age, salary, dbo.multiply(id, age, salary) as result from employee

--create the function for simple interest

create function SI
(@a int, @b int, @c float ) 
returns float
as begin
return (@a * @b * @c)/100
end

select dbo.si(7, 13, 23)

select * from employee

select name, salary as priciple, age as ROI, id as Time, dbo.si(salary, age, id)
as Interest from employee


select name, salary as priciple, age as ROI, id as Time, dbo.si(salary, age, id)
as Interest , (salary + dbo.si(salary, age, id)) as Amount from employee


/* Create a function as Volume to calculate volume of a cylinderical object
Volume = Pi * R * R * H  ( take pi = 3.14)  

In your employee table take age as R and ID as H */

Create function Volume
( @r float, @h float)
returns float
as begin 
return (3.14 * @r * @r * @h)
end

select dbo.volume(4, 9)

select name, age as Radius, id as Hight , dbo.volume(age, id) as c_vol from employee

sp_helptext 'dbo.volume'

alter function Volume  
( @r float, @h float)  
returns float  
as begin   
return (3.142 * @r * @r * @h)  
end

select name, age as Radius, id as Hight , dbo.volume(age, id) as c_vol from employee