/* =====================================================================
   SQL from Zero  ·  Step 4 — SELECT and FROM
   ---------------------------------------------------------------------
   Needs the BankDemo database from Step 3.
   Tip: highlight ONE query and press F5 to run just that query.
   ===================================================================== */

USE BankDemo;   -- make sure we are in the right database
GO

-- 1) All columns, all rows (* = all columns)
SELECT * FROM Customers;

-- 2) Choose only the columns you need (commas between columns)
SELECT FirstName, LastName, Province
FROM Customers;

-- 3) Column order = the order you write them
SELECT Province, FirstName
FROM Customers;

-- 4) Aliases: rename columns in the result with AS
SELECT BranchCode AS Code,
       BranchName AS Branch,
       Province   AS [Home Province]   -- [ ] when the name has a space
FROM Branches;

-- 5) Calculations: how much of each loan has been repaid?
SELECT LoanID, Amount, Outstanding,
       Amount - Outstanding AS Repaid
FROM Loans;

-- 6) Keywords are not case sensitive (both work)
select BranchName from Branches;
SELECT BranchName FROM Branches;

/* ---------------------------------------------------------------------
   COMMON ERRORS — try them to see what happens
   ---------------------------------------------------------------------
   Missing comma:  no error, but LastName becomes an ALIAS for FirstName
       SELECT FirstName LastName FROM Customers;

   Extra comma before FROM:  Msg 156, Incorrect syntax near 'FROM'
       SELECT FirstName, LastName, FROM Customers;

   Wrong database:  Msg 208, Invalid object name 'Customers'
       -> choose BankDemo in the database list, or run  USE BankDemo;
   --------------------------------------------------------------------- */

/* =====================================================================
   EXERCISE
   1. Show ProductName and Category from the Products table.
   2. From Loans, show LoanID, Amount and InterestRate,
      and rename InterestRate to Rate.
   ===================================================================== */

-- ANSWER 1  (5 rows)
SELECT ProductName, Category
FROM Products;

-- ANSWER 2  (120 rows)
SELECT LoanID, Amount, InterestRate AS Rate
FROM Loans;

-- BONUS: show each customer's full name in ONE column
SELECT FirstName + ' ' + LastName AS FullName, Province
FROM Customers;
