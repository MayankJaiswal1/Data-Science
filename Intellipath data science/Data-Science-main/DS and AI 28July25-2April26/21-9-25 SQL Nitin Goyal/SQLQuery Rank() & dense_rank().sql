--Rank() & dense_rank() 

use paytm

select * from employee

select *, rank() over (order by salary desc) as Salary_rank from employee

select * , rank() over (order by age) as young_age_rank from employee

select *, dense_rank() over (order by salary desc) as salary_d_rank from employee

select * , dense_rank() over (order by age) as d_young_age_rank from employee

select * , rank() over (order by age) as young_age_rank,
 dense_rank() over (order by age) as d_young_age_rank from employee