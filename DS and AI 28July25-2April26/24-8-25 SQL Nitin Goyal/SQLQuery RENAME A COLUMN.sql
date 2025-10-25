--RENAME A COLUMN

use paytm 

select * from employee

sp_help 'employee'

sp_rename 'employee.name', 'FirstName'

select * from employee

sp_rename 'employee.salary', 'Earnings'

select * from employee

sp_rename 'employee.firstname', 'Name'

sp_rename 'employee.Earnings', 'Salary'

select * from employee