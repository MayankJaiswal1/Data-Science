--Add constraint while creating table

use paytm

select * from employee

create table school
(SID int not null, Name varchar(255) Not null, Marks int, sports varchar(255),
constraint chk_m CHECK ( marks >= 20))

select * from school

sp_help 'school'

insert into school values (1, 'John', 89, 'Baseball'), (2, 'Mike', 78, 'Hockey')

insert into school values (3, 'Clyde', 19, 'Basketball')