--OPERATORS & CLUASES

use paytm

select * from employee

--less than & less than equal to

select * from employee where age < 30

select * from employee where age < = 30


--Greater than & greater than equal to

select * from employee where salary > 76000

select * from employee where salary > = 76000


--IN

select * from employee

select * from employee where id = 6

select * from employee where id in (1,2,4,6,7,8)

select * from employee where name in ('amit', 'Preeti', 'Shivani')

select * from employee where department in ('IT', 'Accounts')

select * from employee where department not in  ('IT', 'Accounts')
