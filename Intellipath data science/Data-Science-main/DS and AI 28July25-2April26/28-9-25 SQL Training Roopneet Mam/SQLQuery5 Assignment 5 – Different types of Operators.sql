/*
Assignment 5 – Different types of Operators
*/

/*
1. Arrange the ‘Orders’ dataset in decreasing order of amount
Ans-*/

/*
2. Create a table with the name ‘Employee_details1’ consistingof thesecolumns: ‘Emp_id’, ‘Emp_name’, ‘Emp_salary’. Create another tablewiththe name ‘Employee_details2’ consisting of the same columns as the first table
Ans-*/

/*
3. Apply the UNION operator on these two tables
Ans-*/

/*
4. Apply the INTERSECT operator on these two tables
Ans-*/

/*
5. Apply the EXCEPT operator on these two tables
Ans-*/

create table Co 
(id int, lastname varchar(255), firstname varchar(255), middlenamme varchar(255), suffic varchar(255))

bulk insert dbo.co    --database object only for csv not excel
from 'C:\Users\asus\Documents\Documents\Intellipath\DS and AI 28July25-2April26\7-9-25 Nitin Goyal CSV_Excel\tiger.csv'
with 
(format = 'CSV',
FIRSTRow = 2)

select *from  co