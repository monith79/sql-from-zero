/* =====================================================================
   SQL from Zero  ·  Step 7 — ORDER BY, TOP, DISTINCT
   ---------------------------------------------------------------------
   Needs the BankDemo database from Step 3.
   Clause order:  SELECT [DISTINCT | TOP n] columns
                  FROM   table
                  WHERE  filter
                  ORDER BY sort        <- always last
   ===================================================================== */

USE BankDemo;
GO

-- 1) ORDER BY: ascending (A -> Z) is the default
SELECT FirstName, LastName, Province
FROM Customers
ORDER BY FirstName;          -- same as: ORDER BY FirstName ASC

-- 2) DESC: biggest -> smallest
SELECT LoanID, CustomerID, Amount
FROM Loans
ORDER BY Amount DESC;        -- biggest loan first: 119300.00

-- 3) Sort by many columns: Province first, then LastName inside each province
SELECT Province, LastName, FirstName
FROM Customers
ORDER BY Province, LastName;

--    You can mix directions too
SELECT Province, LastName, FirstName
FROM Customers
ORDER BY Province ASC, LastName DESC;

-- 4) Sort by an alias (a calculated column)
SELECT LoanID, Amount, Amount - Outstanding AS Repaid
FROM Loans
ORDER BY Repaid DESC;

-- 5) NULL comes FIRST when sorting ascending (last with DESC)
SELECT FirstName, Phone
FROM Customers
ORDER BY Phone;

-- 6) TOP: limit the number of rows  -> the 5 biggest loans
SELECT TOP 5 LoanID, CustomerID, Amount
FROM Loans
ORDER BY Amount DESC;        -- ALWAYS use TOP with ORDER BY

-- 7) Real example: 5 active loans with the most days past due
SELECT TOP 5 LoanID, CustomerID, Outstanding, DaysPastDue
FROM Loans
WHERE Status = 'Active'
ORDER BY DaysPastDue DESC;   -- loan 1110 is 167 days late

-- 8) DISTINCT: remove duplicates
SELECT Province FROM Customers;            -- 60 rows, many repeats
SELECT DISTINCT Province FROM Customers;   -- 6 rows, one per province

SELECT DISTINCT Status FROM Loans;         -- Active, Closed

-- 9) DISTINCT with many columns = unique COMBINATIONS  (33 rows)
SELECT DISTINCT BranchID, ProductID
FROM Loans
ORDER BY BranchID, ProductID;

-- BONUS: TOP n PERCENT and WITH TIES
SELECT TOP 10 PERCENT LoanID, Amount       -- top 10% of 120 loans = 12 rows
FROM Loans
ORDER BY Amount DESC;

SELECT TOP 3 WITH TIES LoanID, TermMonths  -- also returns rows that tie with the 3rd
FROM Loans
ORDER BY TermMonths DESC;

/* =====================================================================
   EXERCISE
   1. Show the 3 newest customers (by JoinDate).
   2. List all the different product Categories.
   3. Find the 3 active loans with the smallest Outstanding balance.
   ===================================================================== */

-- ANSWER 1: Chenda Nget (2025-05-14), Davy Yim (2025-04-17), Kosal Ly (2025-04-06)
SELECT TOP 3 FirstName, LastName, JoinDate
FROM Customers
ORDER BY JoinDate DESC;

-- ANSWER 2: Agriculture, Business, Consumer, Housing  (4 rows)
SELECT DISTINCT Category
FROM Products
ORDER BY Category;

-- ANSWER 3: loans 1089 (73.87), 1116 (325.17), 1091 (407.57)
SELECT TOP 3 LoanID, Outstanding
FROM Loans
WHERE Status = 'Active'
ORDER BY Outstanding ASC;
