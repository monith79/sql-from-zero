/* =====================================================================
   SQL from Zero  ·  Step 1 — What is SQL & a Database?
   ---------------------------------------------------------------------
   You will run this file after Step 2 (installing SQL Server + SSMS).
   It builds the small Loans table shown in the video and runs the
   first query, so you can see it working on your own computer.
   ===================================================================== */

-- 1) Create a practice database (safe to run more than once)
IF DB_ID('BankDemo') IS NULL
    CREATE DATABASE BankDemo;
GO

USE BankDemo;
GO

-- 2) Create the Loans table from the video
IF OBJECT_ID('dbo.Loans', 'U') IS NOT NULL
    DROP TABLE dbo.Loans;
GO

CREATE TABLE dbo.Loans (
    LoanID    INT           PRIMARY KEY,   -- column: unique number for each loan
    Customer  NVARCHAR(100) NOT NULL,      -- column: customer name
    Branch    NVARCHAR(50)  NOT NULL,      -- column: branch
    Amount    DECIMAL(12,2) NOT NULL,      -- column: loan amount (USD)
    Status    NVARCHAR(20)  NOT NULL       -- column: Active / Closed / Late
);
GO

-- 3) Add the 5 rows (each row = one loan)
INSERT INTO dbo.Loans (LoanID, Customer, Branch, Amount, Status) VALUES
(1001, N'Sok Dara',    N'Phnom Penh',  5000, N'Active'),
(1002, N'Chan Sophea', N'Siem Reap',  12000, N'Active'),
(1003, N'Keo Vanna',   N'Battambang',  3500, N'Closed'),
(1004, N'Lim Rithy',   N'Phnom Penh',  8200, N'Active'),
(1005, N'Heng Malis',  N'Kampot',      1800, N'Late');
GO

-- 4) See the whole table
SELECT * FROM dbo.Loans;

-- 5) The query from the video: loans bigger than $5,000
SELECT Customer, Amount
FROM Loans
WHERE Amount > 5000;
-- Result: Chan Sophea (12,000) and Lim Rithy (8,200).
-- Sok Dara (5,000) is NOT shown, because 5,000 is not greater than 5000.

/* =====================================================================
   EXERCISE (from the video)
   Q1. How many rows and how many columns does the Loans table have?
   Bonus: Name 3 tables a bank might need.

   ANSWER
   Q1. 5 rows (5 loans) and 5 columns (LoanID, Customer, Branch,
       Amount, Status).
   Bonus (examples): Customers, Loans, Branches, Repayments,
       Deposits, Accounts, Employees, Products.

   Try it yourself: change 5000 to 3000 in query 5 and run it again.
   How many rows do you get now?  (Answer: 4)
   ===================================================================== */
