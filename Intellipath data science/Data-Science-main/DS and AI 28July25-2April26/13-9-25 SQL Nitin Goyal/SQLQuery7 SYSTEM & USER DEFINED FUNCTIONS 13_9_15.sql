--System Functions 
-- substring work only with string datatype like varchar & character but not with integer
use paytm

select *from employee

select name from employee

select lower(name) from employee --names in lower case

select upper(name) from employee --upper case

select reverse(name) from employee

select lower(reverse(name)) from employee

select upper(reverse(name)) from employee

select name, lower(name) as Lower_name, upper(name) as upper_name, reverse(name) as rev, 
lower(reverse(name)) as low_rev, upper(reverse(name)) as upp_rev from employee

select name, lower(name) as Lower_name, upper(name) as upper_name, reverse(name) as rev, 
lower(reverse(name)) as low_rev, upper(reverse(name)) as upp_rev from employee order by name


--Concat(merge the columns)
select concat(id, name, age, gender, salary, department, city) from employee

select concat(id,' ', name,' / ', age,' ', gender,' ', salary,' @ ', department,' ', city) from employee

/*Amit id is 1 , age is 33, gender is Male, earning Rs 56000 is working for IT Department, belongs to Delhi*/
select concat(name, ' id is ', id, ' , age is ', age, ' , gender is ', gender , ' ,earning Rs ' , salary, ' is working for '  ,department, ' department, belongs to ', city , '.')as Information from employee

/*AMIT id is 1 , age is 33, gender is Male, earning Rs 56000 is working for IT Department, belongs to DELHI*/
select concat(upper(name), ' ''s id is ', id, ' , age is ', age, ' , gender is ', lower(gender) , ' ,earning Rs ' , salary, ' is working for '  ,department, ' department, belongs to ', upper(city) , '.')as Information from employee
--''s means appostrophe s


--Len 
select name from employee
select name, len(name) from employee
select name, len(name) as len_n, salary , len(salary) as sal_len from employee

--REPLACE(replace string with differnet string(just for display purpose if wanna have permanent change then use update)
select replace('IPLWINNERCHENNAI' , 'CHENNAI', 'KKR')

select replace('This is python class ' , 'python', 'SQL')

select replace (city, 'Delhi', 'New Delhi') as updated_city from employee


--Substring( 9=start of letter, 3=len of word) count space also
select substring('This is SQL class', 1, 4)

select substring('This is SQL class ', 9, 3)

select substring('This is the month of september', 13, 5)

select substring('This is the month of September', 22, 0)

select substring('This is the month of September', 22, 9)

select name, substring(name, 1, 2 ) as initial from Employee

select name, upper(substring(name, 1, 2 )) as initial from Employee --first two name

select name, upper(substring(reverse(name), 1, 2)) as Initial from employee  --last two char
--OR
SELECT name, UPPER(SUBSTRING(name, LEN(name) - 1, 2)) AS last_two_chars FROM Employee


--Generate Default user name & password in below format
-- Username ( first 3 letters of name in capital + first letter of gender in lower + first 2 letters of city in capital + first 2 letters of department in lower)
--Password ( First two letters of name in capital + age + first letter of department in lower + first four letter of city in capital)

select id, name, concat(upper(substring(name, 1, 3)), lower(substring(gender, 1,1)), upper(substring(city,1,2)), lower(substring(department,1,2))) as Username, 
concat(upper(substring(name,1,2)), age, lower(substring(department, 1,1)), '@',  upper(substring(city, 1, 4))) as Password from Employee

---------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------------


--USER DEFINED FUNCTONS

select name, substring(reverse(name), 1,2) from employee --last 2 letter

select name, upper(reverse(substring(reverse(name),1,2))) from employee

create function multiply(
@a int, 
@b int, 
@c int
)
returns int 
as 
Begin 
     return @a * @b * @c
end
--paytm>>Programmability>>Functions>>Scalar>>dbo.multiply
select dbo.multiply(123,65,98)

select id, age, salary, dbo.multiply(id,age,salary) as result from employee

----------------------------------------------------------------------------------------------------------------------------------------
--create the function for simple interest PRT/100
create function SI
(@a int, @b int, @c float)
returns float 
as begin
return (@a * @b * @c)/100
end

select dbo.si(7,13,23)

select *from employee

select name , salary as principle, age as ROI, id as time, dbo.si(salary, age, id) as Interest from employee
select name , salary as principle, age as ROI, id as time, dbo.si(salary, age, id) as Interest, (salary + dbo.si(salary, age, id)) as Amount from employee

--OR
CREATE FUNCTION dbo.SimpleInterest (
    @P DECIMAL(10,2),  -- Principal
    @R DECIMAL(5,2),   -- Rate (%)
    @T DECIMAL(5,2)    -- Time (years)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @SI DECIMAL(10,2);

    SET @SI = (@P * @R * @T) / 100;

    RETURN @SI;
END;
SELECT dbo.SimpleInterest(10000, 5, 2) AS SimpleInterest

-------------------------------------------------------------------------------------------------------------
--Compound Interest
CREATE FUNCTION dbo.TotalWithCI (
    @P DECIMAL(10,2),  -- Principal
    @R DECIMAL(5,2),   -- Annual interest rate in %
    @T DECIMAL(5,2),   -- Time in years
    @N INT             -- Compounding periods per year
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @P * POWER(1 + (@R / 100) / @N, @N * @T);
END;
SELECT dbo.TotalWithCI(10000, 6, 5, 12) AS FinalAmount;
--OR
CREATE FUNCTION dbo.CompoundInterest (
    @P DECIMAL(18,2),  -- Principal
    @R DECIMAL(10,4),  -- Annual rate in %
    @N INT,            -- Compounding periods per year
    @T DECIMAL(10,2)   -- Time in years
)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @A DECIMAL(18,2);

    -- Convert rate to decimal and apply formula
    SET @A = @P * POWER(1 + (@R / 100) / @N, @N * @T);

    RETURN @A;
END;
SELECT dbo.CompoundInterest(10000, 6, 12, 5) AS FinalAmount;

----------------------------------------------------------------------------------------------------------------------------------
--Practical
/*Create a function as Volume to calculate volume of a cylindrical object
Volume = pi*R*R*H (take pi=3.14)
In your employee table take age as R and ID as H */

create function VolC
(@R float, @H float)             --(@pi float= 3.14,@r float, @h float)
Returns float
as Begin
return (3.14* @R* @R *@H)
end
select name , age as Radius, ID as Height, dbo.VolC(age , ID) as Vol from employee

sp_helptext 'dbo.VolC'   --check the code

alter function VolC       --alter / update any data or datatype 
(@R float, @H float)  
Returns float  
as Begin  
return (3.142* @R* @R *@H)  
end
select name , age as Radius, ID as Height, dbo.VolC(age , ID) as Vol from employee

-------------------------------------------------------------------------------------------------------------------------------------




