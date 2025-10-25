/*
Assignment – Module 1 & 2
*/

/*
Problem Statement:
ABC Fashion is a leading retailer with a vast customer base and a team of dedicated sales
representatives. They have a Sales Order Processing System that helps manage customer
orders and interactions.

Dataset:
Find the below information and the script for the table creation and record insertion.
https://drive.google.com/drive/folders/16s99CUGs3yZlpm60FOOECb26h6aXrWr4?usp=sharing
*/

 
CREATE TABLE Salesman ( SalesmanId INT, Name VARCHAR(255), 
                        Commission DECIMAL(10, 2), 
                        City VARCHAR(255), Age INT )

INSERT INTO Salesman VALUES 
(101, 'Joe', 50, 'California', 17), 
(102, 'Simon', 75, 'Texas', 25), 
(103, 'Jessie', 105, 'Florida', 35), 
(104, 'Danny', 100, 'Texas', 22), 
(105, 'Lia', 65, 'New Jersey', 30)

SELECT *FROM Salesman


CREATE TABLE Customer ( SalesmanId INT, CustomerId INT, CustomerName VARCHAR(255), PurchaseAmount INT )

INSERT INTO Customer VALUES 
(101, 2345, 'Andrew', 550),
(103, 1575, 'Lucky', 4500),
(104, 2345, 'Andrew', 4000),
(107, 3747, 'Remona', 2700),
(110, 4004, 'Julia', 4545)

SELECT *FROM Customer


CREATE TABLE Orders (OrderId int, CustomerId int, SalesmanId int, Orderdate Date, Amount money)

INSERT INTO Orders Values 
(5001,2345,101,'2021-07-01',550), 
(5003,1234,105,'2022-02-15',1500)

SELECT *FROM Orders


/*
1. Insert a new record in your Orders table.
Ans-*/
INSERT INTO Orders VALUES (5004, 1575, 103, '2025-09-28', 2000)
SELECT *FROM Orders

/*
2. Add Primary key constraint for SalesmanId column in Salesman table. Add default
constraint for City column in Salesman table. Add Foreign key constraint for SalesmanId
column in Customer table. Add not null constraint in Customer_name column for the
Customer table.
Ans-*/
ALTER TABLE Salesman
ALTER COLUMN SalesmanId INT NOT NULL

ALTER TABLE Salesman
ADD CONSTRAINT PK_Salesman PRIMARY KEY (SalesmanId)
----------------------------------------------------------------
/*wrong 
SELECT name
FROM sys.default_constraints
WHERE parent_object_id = OBJECT_ID('Salesman') AND parent_column_id = (
    SELECT column_id FROM sys.columns 
    WHERE object_id = OBJECT_ID('Salesman') AND name = 'City'
)

SELECT dc.name AS ConstraintName
FROM sys.default_constraints dc
JOIN sys.columns c ON dc.parent_object_id = c.object_id AND dc.parent_column_id = c.column_id
WHERE OBJECT_NAME(dc.parent_object_id) = 'Salesman' AND c.name = 'City'  */

ALTER TABLE Salesman
DROP CONSTRAINT [DF__Salesman__City__12345678]

ALTER TABLE Salesman
ADD CONSTRAINT DF_City DEFAULT 'Unknown' FOR City

------------------------------------------------------
UPDATE Customer
SET SalesmanId = 101
WHERE SalesmanId IN (107, 110)

ALTER TABLE Customer
ADD CONSTRAINT FK_Customer_Salesman FOREIGN KEY (SalesmanId)
REFERENCES Salesman(SalesmanId)
-----------------------------------------------------------
ALTER TABLE Customer
ALTER COLUMN CustomerName VARCHAR(255) NOT NULL


/*
3. Fetch the data where the Customer’s name is ending with ‘N’ also get the purchase
amount value greater than 500.
Ans-*/
SELECT *FROM Customer WHERE CustomerName LIKE '%N' AND PurchaseAmount > 500

/*
4. Using SET operators, retrieve the first result with unique SalesmanId values from two
tables, and the other result containing SalesmanId with duplicates from two tables.
Ans-*/
SELECT SalesmanId FROM Salesman
UNION
SELECT SalesmanId FROM Customer 

SELECT SalesmanId FROM Salesman
INTERSECT
SELECT SalesmanId FROM Customer


/*
5. Display the below columns which has the matching data.
Orderdate, Salesman Name, Customer Name, Commission, and City which has the
range of Purchase Amount between 500 to 1500.
Ans-*/
SELECT o.Orderdate, s.Name AS SalesmanName, c.CustomerName, s.Commission, s.City
FROM Orders o
JOIN Salesman s ON o.SalesmanId = s.SalesmanId
JOIN Customer c ON o.CustomerId = c.CustomerId
WHERE c.PurchaseAmount BETWEEN 500 AND 1500

/*
6. Using right join fetch all the results from Salesman and Orders table.
Ans-*/
SELECT s.*, o.* FROM Salesman s
RIGHT JOIN 
Orders o ON s.SalesmanId = o.SalesmanId