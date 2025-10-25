--Transactions in SQL

use Paytm

select * from employee

update employee set age = 38 where name = 'Amit'
update employee set department = 'Accounts' where name = 'Anjali'
update employee set city = 'Jaipur' where name = 'Arun'
update employee set salary= 80000/0 where name = 'Preeti'

select * from employee


begin try
begin transaction
update employee set age = 45 where name = 'Jasmine'
update employee set department = 'HR' where name = 'Badal'
update employee set city = 'Jaipur' where name = 'Shivani'
update employee set salary= 80000/0 where name = 'Mani'
print 'transaction comitted'
end
try begin catch
rollback transaction
print 'transaction rollback'
end catch

begin try
begin transaction
update employee set age = 45 where name = 'Jasmine'
update employee set department = 'HR' where name = 'Badal'
update employee set city = 'Jaipur' where name = 'Shivani'
update employee set salary= 80000 where name = 'Mani'
print 'transaction comitted'
end
try begin catch
rollback transaction
print 'transaction rollback'
end catch

select * from employee

select * from Employee