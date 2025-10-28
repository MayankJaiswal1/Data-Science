--TRIGGERS

USE Paytm

select * from employee

--After Trigger

create trigger tr_up on employee
after update
as begin
print ' You data has been updated'
end

update employee set age = 37 where name = 'Amit'

select * from employee

create trigger t_in_del on employee
after delete, insert
as begin 
print 'You row has been inserted or deleted'
end

delete from employee where id = 22

insert into employee values (23, 'Jagdish', 35, 'Male', 54000, 'HR','Shimla', 'India')

select * from employee

drop trigger tr_up

drop trigger t_in_del


--Instead of

create trigger trig_up on employee
instead of update
as begin
print 'You do not have permission to update any data'
end

select * from employee

update employee set salary = 47000 where name = 'Anjali'

alter table employee disable trigger trig_up

update employee set salary = 47000 where name = 'Anjali'

select * from employee

alter table employee enable trigger trig_up

create trigger trigg_del on employee
instead of delete
as begin
print 'You cannot delete any data from employee table'
end

select * from employee

delete from employee where department = 'IT'

select * from employee

drop trigger trig_up

drop trigger trigg_del

