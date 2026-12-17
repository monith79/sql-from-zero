/* =====================================================================
   SQL from Zero  ·  Step 10 — Numbers, CAST & CONVERT
   ---------------------------------------------------------------------
   Needs the BankDemo database from Step 3.
   Data types:  INT (whole numbers)   DECIMAL(12,2) (money - never FLOAT)
                VARCHAR / NVARCHAR (text)   DATE (dates)
   ===================================================================== */

USE BankDemo;
GO

-- 1) Maths:  +  -  *  /
--    This month's interest estimate (too many decimals!)
SELECT LoanID, Outstanding, InterestRate,
       Outstanding * InterestRate / 100 / 12 AS MonthlyInterest
FROM Loans
WHERE Status = 'Active';

-- 2) ROUND(number, decimal places)
SELECT LoanID, Outstanding, InterestRate,
       ROUND(Outstanding * InterestRate / 100 / 12, 2) AS MonthlyInterest   -- 1001: 104.40
FROM Loans
WHERE Status = 'Active';

--    Want exactly 2 decimals (no extra zeros)? CAST to DECIMAL(12,2)
SELECT LoanID,
       CAST(ROUND(Outstanding * InterestRate / 100 / 12, 2) AS DECIMAL(12,2)) AS MonthlyInterest
FROM Loans
WHERE Status = 'Active';

-- 3) CEILING (always up), FLOOR (always down), ABS (no minus sign)
SELECT CEILING(2.1) AS Up,       -- 3
       FLOOR(2.9)   AS Down,     -- 2
       ABS(-500)    AS NoMinus,  -- 500
       ROUND(2.5, 0) AS Rounded; -- 3.0

-- 4) TRAP: integer division  (INT / INT = INT)
SELECT LoanID, TermMonths,
       TermMonths / 12   AS Years_Wrong,   -- 18 / 12 = 1   (decimals thrown away)
       TermMonths / 12.0 AS Years_Right    -- 18 / 12.0 = 1.500000
FROM Loans;

-- 5) Percentage repaid
SELECT LoanID, Amount, Outstanding,
       ROUND((Amount - Outstanding) / Amount * 100, 1) AS PctRepaid   -- 1001: 44.2
FROM Loans
WHERE Status = 'Active';

-- 6) CAST(value AS new type)
SELECT CAST('123' AS INT)          AS TextToNumber,   -- 123
       CAST(1001 AS VARCHAR(10))   AS NumberToText,   -- '1001'
       CAST(10661.73 AS INT)       AS CutDecimals;    -- 10661 (cuts, does NOT round)

-- 7) Text + number ERROR
-- SELECT 'Loan ' + LoanID AS Label FROM Loans;
--   -> Msg 245: Conversion failed when converting the varchar value 'Loan ' to data type int.

--    Fix 1: CAST the number to text
SELECT 'Loan ' + CAST(LoanID AS VARCHAR(10)) AS Label
FROM Loans;

--    Fix 2: CONCAT converts everything for you
SELECT CONCAT('Loan ', LoanID, ': $', Amount) AS Label   -- 'Loan 1001: $19100.00'
FROM Loans;

-- 8) CONVERT(type, value, style)  -> date styles
SELECT LoanID, DisbursedDate,
       CONVERT(VARCHAR(10), DisbursedDate, 103) AS Style103,   -- 11/11/2024  dd/mm/yyyy
       CONVERT(VARCHAR(10), DisbursedDate, 101) AS Style101    -- 11/11/2024  mm/dd/yyyy
FROM Loans;

-- 9) TRY_CAST: NULL instead of an error
-- SELECT CAST('abc' AS INT);       -- error, query stops
SELECT TRY_CAST('abc' AS INT) AS Result;   -- NULL, query keeps running

-- 10) Nice-looking numbers
SELECT LoanID,
       FORMAT(Amount, 'N2')      AS Amount,        -- 19,100.00
       FORMAT(Outstanding, 'N2') AS Outstanding    -- 10,661.73
FROM Loans
WHERE Status = 'Active';

--     USD -> KHR at an EXAMPLE rate of 4,100
SELECT LoanID, Amount AS AmountUSD,
       Amount * 4100 AS AmountKHR
FROM Loans
WHERE Status = 'Active';

/* =====================================================================
   EXERCISE
   1. Show each loan's term in years, with decimals.
   2. Make text like 'Loan 1001 - 11.75%'.
   3. Show each loan amount in riel (x 4,100), formatted with commas.
   ===================================================================== */

-- ANSWER 1  (1004: 18 months = 1.500000 years)
SELECT LoanID, TermMonths,
       TermMonths / 12.0 AS Years
FROM Loans;

-- ANSWER 2  ('Loan 1001 - 11.75%')
SELECT CONCAT('Loan ', LoanID, ' - ', InterestRate, '%') AS Label
FROM Loans;

-- ANSWER 3  (1001: 78,310,000)
SELECT LoanID,
       FORMAT(Amount * 4100, 'N0') AS AmountKHR
FROM Loans;
