--Import CSV / Excel file

create table College
(id int, lastname varchar(255), firstname varchar(255), middlenamme varchar(255), suffic varchar(255))

bulk insert dbo.college    --database object only for csv not excel
from 'C:\Users\asus\Documents\Documents\Intellipath\DS and AI 28July25-2April26\7-9-25 Nitin Goyal CSV_Excel\tiger.csv'
with 
(format = 'CSV',
FIRSTRow = 2)

select *from college

--Note excel/csv must be closed , not in download folder as it can have less permission , FIRSTROW is the where data start in excel like row=2

--advantage of manual insertion is that you can import partial data
create table stu_data
(id int, lastname varchar(255), firstname varchar(255), middlenamme varchar(255), suffic varchar(255))

bulk insert dbo.stu_data    --database object only for csv not excel
from 'C:\Users\asus\Documents\Documents\Intellipath\DS and AI 28July25-2April26\7-9-25 Nitin Goyal CSV_Excel\tiger.csv'
with 
(format = 'CSV',
FIRSTRow = 5, LASTROW = 15)

bulk insert dbo.stu_data    --database object only for csv not excel
from 'C:\Users\asus\Documents\Documents\Intellipath\DS and AI 28July25-2April26\7-9-25 Nitin Goyal CSV_Excel\tiger.csv'
with 
(format = 'CSV',
FIRSTRow = 50, LASTROW = 150)
select *from stu_data


--GUI Data Import data
use paytm
select *from Camel  --Paytm>>Tasks>>Import flat file >> browse path>> next >>Finish


--SYSTEM FUNCTION
--1. Aggregate Function
use paytm
select *from employee

--SUM
select sum(salary) as Sum from employee

--MAX
select max(salary)as Max from employee

--MIN
select min(salary) as min from employee

--AVG
select avg(salary)as avg from employee

--Second MaX Salary
SELECT MAX(salary) AS Second_Highest_Salary
FROM employee
WHERE salary < (SELECT MAX(salary) FROM employee)

--Second min salary
SELECT MIN(salary) AS Second_Min_Salary
FROM employee
WHERE salary > (SELECT MIN(salary) FROM employee);

--Departmaent wise avg salary
--any aggregate function can be used by group by clause
select department , avg(salary) as avg_salary from employee group by department

select *from employee where salary = (select max(salary) from employee)

--3rd Highest Salary
SELECT TOP 1 salary 
FROM (
    SELECT DISTINCT TOP 3 salary 
    FROM employee 
    ORDER BY salary DESC
) AS sub
ORDER BY salary ASC
--OR
SELECT MAX(salary) AS Third_Highest_Salary
FROM employee
WHERE salary < (
    SELECT MAX(salary) 
    FROM employee
    WHERE salary < (SELECT MAX(salary) FROM employee)
)


--✅ 3rd Lowest Salary
SELECT TOP 1 salary 
FROM (
    SELECT DISTINCT TOP 3 salary 
    FROM employee 
    ORDER BY salary ASC
) AS sub
ORDER BY salary DESC
--OR
SELECT MIN(salary) AS Third_Lowest_Salary
FROM employee
WHERE salary > (
    SELECT MIN(salary) 
    FROM employee
    WHERE salary > (SELECT MIN(salary) FROM employee)
)


--COUNT (count the number of rows)
select count(*) from employee
select count(name) from employee
select count(city) from employee
select *from employee

select count(department)as Dep from employee
select count(distinct department)as Distinct_Department from employee
