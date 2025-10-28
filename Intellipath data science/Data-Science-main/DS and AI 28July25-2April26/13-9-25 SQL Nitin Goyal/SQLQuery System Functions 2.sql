--System Functions 2

use paytm

select * from employee

select name from employee

--lower

select lower(name) from employee

--upper

select upper(name) from employee

--reverse

select reverse(name) from employee

select lower(reverse(name))  from employee

select upper(reverse(name)) from employee

select name, lower(name) as Lower_name, upper(name) as upper_name, reverse(name) as rev,
lower(reverse(name))  as low_rev, upper(reverse(name)) as upp_rev from employee

select name, lower(name) as Lower_name, upper(name) as upper_name, reverse(name) as rev,
lower(reverse(name))  as low_rev, upper(reverse(name)) as upp_rev from employee order by name


--Concat

select * from employee

select concat(id, name, age, gender, salary, department, city) from employee

select concat(id,'  ', name, '  ' ,age, '  ', gender,'  ', salary,' ', department,'  ', city)
 from employee

 select concat(id,'  ', name, ' / ' ,age, '  ', gender,'  ', salary,'  @ ', department,'  ', city)
 from employee

 /* Amit id is 1 , age is 33, gender is male, earnning Rs 56000 is worrking for IT
 Department, belongs to Delhi. */

 select concat(name, ' id is ', id, ' , age is ', age, ' , gender is ', gender, 
 ' , earning Rs. ', salary, ' is working for ', department, ' department, belongs to ',
 city, '.') as Information from employee

 
 /* AMIT id is 1 , age is 33, gender is male, earnning Rs 56000 is worrking for IT
 Department, belongs to DELHI. */

  select concat(upper(name), ' id is ', id, ' , age is ', age, ' , gender is ', lower(gender), 
 ' , earning Rs. ', salary, ' is working for ', upper(department), ' department, belongs to ',
 upper(city), '.') as Information from employee

 --Len

 select name from employee

 select name, len(name) from employee

 select name, len(name) as len_n , salary, len(salary) as sal_len from employee


 --Replace

 select replace('IPLWINNERCHENNAI', 'CHENNAI', 'KKR')

 select replace('This is python class', 'python', 'SQL')

 select *, replace(city, 'delhi', 'New Delhi') as updated_city from employee

 select * from employee


 --Substring

 select substring('This is SQL class', 1, 4)

  select substring('This is SQL class', 9, 3)

  select substring('This is the month of September', 13, 5 )

   select substring('This is the month of September', 22, 9 )

   select name, substring(name, 1, 2) as Initial from employee

    select name, upper(substring(name, 1, 2)) as Initial from employee

	 select name, upper(substring(reverse(name), 1, 2)) as Initial from employee

select * from employee

/* Generate default USERNAME AND PASSWORD IN BELOW FORMAT
Username( first three letters of name in capital + first letter of gender in lower +
first two letters of city in capital + first two letters of department in lower )
Password (First two letters of name in capital + age + first letter of department in lower + @ +
first four letter of city in capital) */

select id, name, concat(upper(substring(name, 1, 3)), lower(substring(gender, 1, 1 )),
upper(substring(city, 1, 2)), lower(substring(department, 1,2))) as USERNAME, 
concat(upper(substring(name, 1,2)), age, lower(substring(department, 1, 1)), '@', 
upper(substring(city, 1, 4))) as Password  from employee

select id, name, concat(upper(substring(name, 1, 3)), lower(substring(gender, 1, 1 )),
upper(substring(city, 1, 2)), lower(substring(department, 1,2))) as USERNAME, 
concat(upper(substring(name, 1,2)), age, lower(substring(department, 1, 1)), '@', 
upper(substring(city, 1, 4))) as Password into emp_pass from employee

select * from emp_pass