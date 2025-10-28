--Temp Tables

use paytm

create table #school
(Sid int, name varchar(255), class int, sports varchar(255))

select * from #school

insert into #school values (1, 'John', 10, 'Baseball'), (2, 'Andrea', 11, 'Badminton')

select * from #school


/* All the tables starting with # symbol are temp tables.
The temp tables are stored in system databses in tempbd inside temporary tables folder.
When we close the active session the temp tables are automatically dropped */

use Paytm

select * from employee

select * into #lotus from employee

select * from #lotus

select * into cactus from #lotus

select * from cactus