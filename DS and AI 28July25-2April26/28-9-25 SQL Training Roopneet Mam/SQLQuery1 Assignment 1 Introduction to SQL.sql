
/* Assignment 1- Introduction to SQLServer */

/*
1. Install MS SQL Server
Ans- go to official microsoft website and download the mssql server
   -installer(choose developer edition)
   -launch the setup file
   - select custom for advance features
   -accept lisence and terms and choose installation path, configure server settings
   -click on install, use ssms to connect you sql server
 
2. Give the difference between Char and Varchar data type. 
Ans- CHAR: Fixed-size character. It is fixed-length and used to store text.
     Example: Define CHAR(10) and store 5 characters — it still reserves all 10 spaces.
     VARCHAR: Variable-size character. It is variable-length and used to store text.
     Example: Define VARCHAR(50) and store 5 characters — only 5 spaces are used.

-- char ->stands for character, it is fixed-length that is used to store
--text--
--if you define char(10) and store 5 character,still it reserve all the space

--varchar -> stands for varaible character , it is a varaible length datatype
-- to store text
--if you define varchar(50), and store 5 chartcer , sql will only 5 space 

--difference between char and varchar
--storage -> fixed length -> variable length storage
-- memory -> lot of memory -> less memory


3. Explain the types of SQL Commands.
Ans- SQL commands are instructions used to communicate with a database.
     DDL – Data Definition Language → defines and modifies the structure of tables
     DML – Data Manipulation Language → INSERT, UPDATE, DELETE, SELECT
     DCL – Data Control Language → GRANT, REVOKE
     TCL – Transaction Control Language → COMMIT, ROLLBACK
     DQL – Data Query Language → SELECT

4. Explain NVarchar and Nchar.
Ans- --nchar -> fixed length datatype
 -- always reserves the defined space ,
 --store unicode characters (support multiple languages)

 --nvarchar --variable length datatype
 -- it takes only required space to store character
 -- store unicode character

 --storage type
 --memory 
 --performance 

 -- difference between  varchar and nvarchar
 --varchar -- ? character storage
 --nvarchar --> unicode support

*/