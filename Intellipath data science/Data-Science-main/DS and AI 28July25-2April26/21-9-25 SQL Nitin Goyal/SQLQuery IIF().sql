--IIF()

use paytm

select * from employee

select *, iif( salary > 70000, '30% Tax Slab', '10% Tax slab') as Tax_slab from employee

select *, iif(department in ('IT', 'HR'), 'Engineering Domain', 'Finance Domain') as 
Domain from employee

select *, iif( age < 35 , 'Software Engineer', 'Senior software enginner') as Designation
from employee order by age

select *, IIF( age < 27, 'Junior Software Engineer', iif( age < 29, 'Software Engineer',
iif( age < 30, 'Senior Software Engineer', iif( age < 35, 'Technical Lead', 
iif( age < 39, 'Team Lead', IIf( AGE < 44, 'Manager', 
iif( age < 45, 'Senior Manager', 'Vice President'))))))) as Designation from employee

select *, IIF( age < 27, 'Junior Software Engineer', iif( age < 29, 'Software Engineer',
iif( age < 30, 'Senior Software Engineer', iif( age < 35, 'Technical Lead', 
iif( age < 39, 'Team Lead', IIf( AGE < 44, 'Manager', 
iif( age < 45, 'Senior Manager', 'Vice President'))))))) as Designation 
into emp_ds from employee

select * from emp_ds
