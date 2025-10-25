--Practical on constraint

use paytm

create table University (UID int not null, Name varchar(255), course varchar(255), 
subject varchar(255), Constraint ch_cou CHECK (course in ( 'BBA', 'BCA', 'B.tech', 'MBA'))) 

select * from University 

 sp_help 'University' 
 
 insert into University values (1, 'Amit', 'BBA', 'Accounts'), 
(2, 'Priya', 'B.TECH', 'ELECTRONICS'), (3, 'ANJALI', 'BCA', 'COMMERCE'), 
(4, 'HEMA', 'MBA', 'FINANCE'), (5, 'VINI', 'BBA', 'Accounts'), (6, 'UPASANA', 'BCA', 'PYTHON'),
(7, 'GARIMA', 'MBA', 'FINANCE')
  
   select * from University

