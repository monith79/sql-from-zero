/* =====================================================================
   SQL from Zero  ·  Step 9 — Date functions
   ---------------------------------------------------------------------
   Needs the BankDemo database from Step 3.
   Always write dates as 'YYYY-MM-DD'  (e.g. '2026-11-30').
   In this lesson our fixed report date is '2026-11-30' so results match.
   ===================================================================== */

USE BankDemo;
GO

-- 1) Today
SELECT GETDATE()               AS NowWithTime,   -- date + time
       CAST(GETDATE() AS DATE) AS TodayOnly;     -- date only

-- 2) YEAR / MONTH / DAY  -> numbers
SELECT LoanID, DisbursedDate,
       YEAR(DisbursedDate)  AS Yr,     -- 2024
       MONTH(DisbursedDate) AS Mon,    -- 11
       DAY(DisbursedDate)   AS Dy      -- 11
FROM Loans;

-- 3) DATENAME -> names  (language follows your SQL Server settings)
SELECT LoanID, DisbursedDate,
       DATENAME(MONTH,   DisbursedDate) AS MonthName,   -- 'November'
       DATENAME(WEEKDAY, DisbursedDate) AS DayName      -- 'Monday'
FROM Loans;

-- 4) DATEADD(unit, how many, date)
SELECT DATEADD(MONTH, 3, '2026-11-30') AS ThreeMonthsLater;   -- 2027-02-28

SELECT LoanID, DisbursedDate, TermMonths, MaturityDate,
       DATEADD(MONTH, TermMonths, DisbursedDate) AS CalcMaturity  -- = MaturityDate
FROM Loans;

-- 5) DATEDIFF(unit, start date, end date)
SELECT LoanID, DisbursedDate,
       DATEDIFF(DAY,   DisbursedDate, '2026-11-30') AS DaysOld,    -- loan 1001: 749
       DATEDIFF(MONTH, DisbursedDate, '2026-11-30') AS MonthsOld   -- loan 1001: 24
FROM Loans;

-- 6) CAREFUL: DATEDIFF(YEAR) only counts year changes
SELECT FirstName, DateOfBirth,
       DATEDIFF(YEAR, DateOfBirth, '2026-11-30') AS Age   -- Sophea shows 43, real age is 42
FROM Customers;
-- (Exact age with CASE -> Step 11)

-- 7) EOMONTH: end of the month (great for month-end reports)
SELECT EOMONTH('2026-02-10') AS MonthEnd;      -- 2026-02-28

SELECT LoanID, DisbursedDate,
       EOMONTH(DisbursedDate) AS MonthEnd
FROM Loans;

SELECT EOMONTH('2026-11-30', -1) AS LastMonthEnd;   -- 2026-10-31 (bonus: month offset)

-- 8) FORMAT: display style (slow on big tables -> display only)
SELECT LoanID, DisbursedDate,
       FORMAT(DisbursedDate, 'dd-MMM-yyyy') AS Pretty,      -- 11-Nov-2024
       FORMAT(DisbursedDate, 'yyyy-MM')     AS YearMonth    -- 2024-11
FROM Loans;

-- 9) Filtering by date: both return 36 loans
-- OK
SELECT * FROM Loans
WHERE YEAR(DisbursedDate) = 2025;

-- Better: a range (faster, and correct even if the column has a time part)
SELECT * FROM Loans
WHERE DisbursedDate >= '2025-01-01'
  AND DisbursedDate <  '2026-01-01';

/* =====================================================================
   EXERCISE
   1. How many customers joined in 2024?
   2. Show each loan with the month name and year it was disbursed.
   3. How many active loans mature in 2027?
   ===================================================================== */

-- ANSWER 1: 13 customers
SELECT *
FROM Customers
WHERE JoinDate >= '2024-01-01'
  AND JoinDate <  '2025-01-01';

-- ANSWER 2  (120 rows, e.g. 1001 -> November 2024)
SELECT LoanID,
       DATENAME(MONTH, DisbursedDate) AS MonthName,
       YEAR(DisbursedDate)            AS Yr
FROM Loans;
--  or in one column:
SELECT LoanID,
       DATENAME(MONTH, DisbursedDate) + ' ' + CAST(YEAR(DisbursedDate) AS VARCHAR(4)) AS Disbursed
FROM Loans;

-- ANSWER 3: 21 loans
SELECT *
FROM Loans
WHERE Status = 'Active'
  AND MaturityDate >= '2027-01-01'
  AND MaturityDate <  '2028-01-01';
