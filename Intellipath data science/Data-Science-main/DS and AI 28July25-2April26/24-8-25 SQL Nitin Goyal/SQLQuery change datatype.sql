--change datatype

use paytm

sp_help 'employee'

alter table employee alter column id varchar(255)

alter table employee alter column id int