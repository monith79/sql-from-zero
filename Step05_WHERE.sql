/* =====================================================================
   SQL from Zero  ·  Step 5 — WHERE: filtering rows
   ---------------------------------------------------------------------
   Needs the BankDemo database from Step 3.
   Highlight ONE query and press F5 to run just that query.
   ===================================================================== */

USE BankDemo;
GO

-- 1) Equal: customers in Kampot  (7 rows)
SELECT *
FROM Customers
WHERE Province = 'Kampot';          -- text needs 'single quotes'

-- 2) Greater than: loans over $50,000  (15 rows)
SELECT LoanID, CustomerID, Amount, Status
FROM Loans
WHERE Amount > 50000;               -- numbers: no quotes

-- Other operators:  =   <>   >   <   >=   <=
SELECT FirstName, LastName, JoinDate
FROM Customers
WHERE JoinDate >= '2024-01-01';     -- dates need 'quotes' too

-- 3) AND: both conditions must be true  (9 rows)
SELECT LoanID, Amount, Outstanding, DaysPastDue
FROM Loans
WHERE Status = 'Active'
  AND DaysPastDue > 30;

-- 4) OR: at least one condition is true  (16 rows)
SELECT FirstName, LastName, Province
FROM Customers
WHERE Province = 'Kampot'
   OR Province = 'Kampong Cham';

-- 5) IN: shorter way to write many ORs  (same 16 rows)
SELECT FirstName, LastName, Province
FROM Customers
WHERE Province IN ('Kampot', 'Kampong Cham');

-- NOT IN: everything except the list  (36 rows)
SELECT FirstName, LastName, Province
FROM Customers
WHERE Province NOT IN ('Phnom Penh');

-- 6) BETWEEN: a range, BOTH ends included  (18 rows)
SELECT LoanID, Amount, ProductID
FROM Loans
WHERE Amount BETWEEN 10000 AND 20000;

-- BETWEEN with dates: loans given out Jan–Jun 2026  (18 rows)
SELECT LoanID, DisbursedDate, Amount
FROM Loans
WHERE DisbursedDate BETWEEN '2026-01-01' AND '2026-06-30';

-- 7) LIKE: text patterns
--    %  = any characters (zero or more)
--    _  = exactly one character
SELECT FirstName, LastName FROM Customers WHERE FirstName LIKE 'S%';    -- starts with S   (19 rows)
SELECT FirstName, LastName FROM Customers WHERE FirstName LIKE '%ph%';  -- contains "ph"   (5 rows)
SELECT FirstName, LastName FROM Customers WHERE LastName  LIKE '_ao';   -- M + ao = Mao

-- 8) Mixing AND with OR: ALWAYS use brackets
-- Correct: active loans that are Micro (1) or Agriculture (5)   (35 rows)
SELECT LoanID, ProductID, Amount, Status
FROM Loans
WHERE Status = 'Active'
  AND (ProductID = 1 OR ProductID = 5);

-- Wrong: no brackets, so SQL does AND first
-- = (Active AND Micro) OR (ANY Agriculture loan, even Closed)   (52 rows)
SELECT LoanID, ProductID, Amount, Status
FROM Loans
WHERE Status = 'Active'
  AND ProductID = 1 OR ProductID = 5;

/* ---------------------------------------------------------------------
   COMMON MISTAKES
   WHERE Province = Kampot      -> Msg 207: Invalid column name 'Kampot'
                                   (forgot the quotes)
   WHERE Province = ‘Kampot’    -> curly quotes copied from Word/Telegram
                                   always type straight quotes: 'Kampot'
   --------------------------------------------------------------------- */

/* =====================================================================
   EXERCISE
   1. How many active loans are at BranchID 1?
   2. Find customers whose LastName starts with K.
   3. How many loans have an InterestRate between 12 and 15?
   ===================================================================== */

-- ANSWER 1: 11 loans
SELECT *
FROM Loans
WHERE Status = 'Active'
  AND BranchID = 1;

-- ANSWER 2: 6 customers (Kim and Keo)
SELECT FirstName, LastName
FROM Customers
WHERE LastName LIKE 'K%';

-- ANSWER 3: 52 loans
SELECT *
FROM Loans
WHERE InterestRate BETWEEN 12 AND 15;

-- (Tip: count the rows at the bottom-right of SSMS, or wait for
--  COUNT(*) in Step 12!)
