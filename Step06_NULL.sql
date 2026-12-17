/* =====================================================================
   SQL from Zero  ·  Step 6 — NULL: missing data
   ---------------------------------------------------------------------
   Needs the BankDemo database from Step 3.
   NULL = no value (missing / unknown).  NULL is NOT 0 and NOT ''.
   ===================================================================== */

USE BankDemo;
GO

-- 1) Look at the data: SSMS shows missing values as NULL
SELECT CustomerID, FirstName, Phone, Email
FROM Customers;

-- 2) THE TRAP: "= NULL" never works  ->  0 rows
SELECT CustomerID, FirstName, Phone
FROM Customers
WHERE Phone = NULL;

-- 3) Correct: IS NULL  ->  8 customers with no phone
SELECT CustomerID, FirstName, LastName, Phone
FROM Customers
WHERE Phone IS NULL;

-- IS NOT NULL  ->  52 customers with a phone   (8 + 52 = 60)
SELECT CustomerID, FirstName, LastName, Phone
FROM Customers
WHERE Phone IS NOT NULL;

-- 4) Hidden trap: <> (and >, <) skip NULL rows
--    You expect 59 rows, but you get 51 (the 8 NULL phones are skipped)
SELECT *
FROM Customers
WHERE Phone <> '017 328 715';

--    Fix: include the NULL rows yourself  ->  59 rows
SELECT *
FROM Customers
WHERE Phone <> '017 328 715'
   OR Phone IS NULL;

-- 5) NULL spreads in calculations:  100 + NULL = NULL,  'Sok' + NULL = NULL
SELECT FirstName, Email,
       FirstName + ' - ' + Email AS Contact      -- NULL when Email is NULL
FROM Customers;

--    CONCAT() treats NULL as '' so the result does not disappear
SELECT FirstName, Email,
       CONCAT(FirstName, ' - ', Email) AS Contact
FROM Customers;

-- 6) ISNULL(column, value if NULL)
SELECT FirstName, LastName,
       ISNULL(Phone, 'No phone') AS Phone
FROM Customers;

-- 7) COALESCE(a, b, c, ...) = first value that is NOT NULL
SELECT FirstName,
       COALESCE(Phone, Email, 'No contact') AS Contact
FROM Customers;

/* =====================================================================
   EXERCISE
   1. How many customers have no Email?
   2. How many customers have no Phone AND no Email?
   3. Show FirstName and Email, with 'No email' when Email is missing.
   ===================================================================== */

-- ANSWER 1: 37 customers
SELECT *
FROM Customers
WHERE Email IS NULL;

-- ANSWER 2: 7 customers
SELECT *
FROM Customers
WHERE Phone IS NULL
  AND Email IS NULL;

-- ANSWER 3: 60 rows
SELECT FirstName,
       ISNULL(Email, 'No email') AS Email
FROM Customers;
