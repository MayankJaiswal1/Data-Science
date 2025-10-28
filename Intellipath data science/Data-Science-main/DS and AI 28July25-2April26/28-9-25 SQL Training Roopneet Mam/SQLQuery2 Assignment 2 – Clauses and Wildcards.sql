/*
Assignment 2 – Clauses and Wildcards

1. Create a customer table which comprises of these columns: ‘customer_id’,
‘first_name’, ‘last_name’, ‘email’, ‘address’, ‘city’,’state’,’zip’ 
Ans- 
*/
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    address VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    zip VARCHAR(50)
)

/*2. Insert 5 new records into the table
Ans- */
INSERT INTO customer  VALUES
(1, 'George', 'Smith', 'george.smith@gmail.com', '123 Elm St', 'SanJose', 'CA', '95112'),
(2, 'Grace', 'Miller', 'grace.miller@yahoo.com', '456 Oak St', 'SanJose', 'CA', '95113'),
(3, 'Gary', 'Brown', 'gary.brown@gmail.com', '789 Pine St', 'LosAngeles', 'CA', '90001'),
(4, 'Linda', 'Garcia', 'linda.garcia@gmail.com', '321 Maple St', 'SanJose', 'CA', '95114'),
(5, 'Gina', 'Lopez', 'gina.lopez@hotmail.com', '654 Cedar St', 'SanJose', 'CA', '95115')
select *from customer

/*3. Select only the ‘first_name’ and ‘last_name’ columns fromthe customer table
Ans-*/
SELECT first_name, last_name FROM customer

/* 4. Select those records where ‘first_name’ starts with “G” and city is ‘SanJose’. 
Ans-*/
SELECT * FROM customer WHERE first_name LIKE 'G%' AND city = 'SanJose'

/* 5. Select those records where Email has only ‘gmail’. 
Ans- */
SELECT * FROM customer WHERE email LIKE '%@gmail.com'

/* 6. Select those records where the ‘last_name’ doesn't end with “A”.
Ans- */
SELECT * FROM customer WHERE last_name NOT LIKE '%A'

