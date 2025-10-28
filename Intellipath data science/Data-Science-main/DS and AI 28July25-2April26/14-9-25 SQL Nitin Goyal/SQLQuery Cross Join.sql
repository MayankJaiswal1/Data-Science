--Cross Join (A * B) ( 20 rows * 19 rows ) = 380 rows 

use paytm

select * from employee  --( 20 rows)

select * from project   -- (19 rows )

select * from employee cross join project