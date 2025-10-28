/*
Assignment 4 – Different Types of Fuctions
*/

/*
Functions

->Functions are used to perform specific operation on data
->1.single row functions: these functions work on each row individually
                          return one value per row
                          upper(), lower(), length(), substring(), currdate(), now(), month(), datediff etc
 ->2. aggregate function: these function works on group of rows and return thr single result
                          count(), sum(), min(), max(), avg()
->3. User Defined Function: these are custom function created by users
                           a) scaler valued function: these functions return single value
                           b) tabled valued function: these function return table 
 */

/*
1. Use the inbuilt functions and find the minimum, maximumand averageamount from the orders table
Ans-*/
SELECT MIN(Amount) AS MinAmount, MAX(Amount) AS MaxAmount, AVG(Amount) AS AvgAmount FROM Orders

/*
2. Create a user-defined function which will multiply the given number with10
Ans-*/
--singled value function
CREATE FUNCTION dbo.MultiplyBy10 (@num INT)
RETURNS INT
AS
BEGIN
    RETURN (@num * 10)
END

SELECT dbo.MultiplyBy10(7)

/*
3. Use the case statement to check if 100 is less than 200, greater than 200 or equal to 200 and print the corresponding value.
Ans-*/
SELECT 
    CASE 
        WHEN 100 < 200 THEN '100 is less than 200'
        WHEN 100 > 200 THEN '100 is greater than 200'
        ELSE '100 is equal to 200'
    END AS ComparisonResult
--OR
select iif(100 < 200, '100 is greater',   '100 is not less than 200') as comparisonresult

/*
4. Using a case statement, find the status of the amount. Set the status of the amount as high amount, low amount or medium amount based upon the condition.
Ans-*/
SELECT order_id, amount,
    CASE 
        WHEN amount < 1000 THEN 'Low Amount'
        WHEN amount BETWEEN 1000 AND 5000 THEN 'Medium Amount'
        ELSE 'High Amount'
    END AS AmountStatus
FROM Orders
select *from orders

/*
5. Create a user-defined function, to fetch the amount greater than then given input.
Ans-*/
--Tabled value function
CREATE FUNCTION dbo.GetOrdersAboveAmount (@minAmount MONEY)
RETURNS TABLE
AS
RETURN
    SELECT * FROM Orders WHERE Amount > @minAmount

SELECT * FROM dbo.GetOrdersAboveAmount(200)
--OR
CREATE FUNCTION great (@minAmount MONEY)
RETURNS TABLE
AS
RETURN
    SELECT * FROM Orders WHERE Amount > @minAmount

SELECT * FROM Great(200)
