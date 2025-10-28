/*
Assignment 3 – Different Types of Joins
*/

/*
joins--
-- joins means combine rows from two or more tables based on realted column
-- inner join --return only matching rows from both the table
--- left join -- return all the rows from left and only matched from right table
-- right join --return on rows from right table and match from left table 
--full outer join --return all the rows from left and right table
--cross join -- a cross join returns the cartesian product of two tables
--self join -- a self join is when a table joins itself
*/

/*
1. Create an ‘Orders’ table which comprises of these columns: ‘order_id’,‘order_date’, ‘amount’, ‘customer_id’. 
Ans-*/
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    amount Money,
    customer_id INT
)
/*
Note-Money Datatype: Stores currency values with 4 decimal places.
     Range: −922,337,203,685,477.5808 to 922,337,203,685,477.5807
     Good for financial data, but for high precision (e.g., interest calculations), consider using DECIMAL(19,4) instead.
*/

/*
2. Insert 5 new records. 
Ans-*/
INSERT INTO Orders VALUES
(101, '2025-09-01', 250.00, 1),
(102, '2025-09-02', 150.00, 2),
(103, '2025-09-03', 300.00, 3),
(104, '2025-09-04', 175.00, 4),
(105, '2025-09-05', 400.00, 6)

/*
3. Make an inner join on ‘Customer’ and ‘Orders’ tables on the ‘customer_id’ column. 
Ans-*/
SELECT *FROM Customer c 
INNER JOIN 
Orders o ON c.customer_id = o.customer_id

/*
4. Make left and right joins on ‘Customer’ and ‘Orders’ tables on the‘customer_id’ column. 
Ans-*/
SELECT *FROM Customer c
LEFT JOIN 
Orders o ON c.customer_id = o.customer_id

SELECT *FROM Customer c
RIGHT JOIN 
Orders o ON c.customer_id = o.customer_id


/*
5. Make a full outer join on ‘Customer’ and ‘Orders’ table on the ‘customer_id’ column. 
Ans-*/
SELECT *FROM Customer c
FULL OUTER JOIN 
Orders o ON c.customer_id = o.customer_id

/*
6. Update the ‘Orders’ table and set the amount to be 100 where‘customer_id’ is 3.
Ans-*/
UPDATE Orders SET amount = 100.00 WHERE customer_id = 3
