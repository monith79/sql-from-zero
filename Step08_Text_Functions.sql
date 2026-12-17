/* =====================================================================
   SQL from Zero  ·  Step 8 — Text functions
   ---------------------------------------------------------------------
   Needs the BankDemo database from Step 3.
   A function:  NAME(value)  ->  result.  The table itself never changes.
   ===================================================================== */

USE BankDemo;
GO

-- 1) UPPER / LOWER
SELECT FirstName, LastName,
       UPPER(LastName)  AS Upper_Last,     -- 'Ouk'    -> 'OUK'
       LOWER(FirstName) AS Lower_First     -- 'Sovann' -> 'sovann'
FROM Customers;

-- 2) LEN: number of characters (spaces at the END are not counted)
SELECT FirstName, LEN(FirstName) AS Letters
FROM Customers
ORDER BY Letters DESC;                     -- longest: 9 (Bunthoeun, Sokunthea)

SELECT LEN('Sok   ') AS L;                 -- 3, not 6

-- 3) LEFT / RIGHT
SELECT BranchCode, BranchName,
       LEFT(BranchCode, 2)  AS Region,     -- 'PP01' -> 'PP'
       RIGHT(BranchCode, 2) AS Number      -- 'PP01' -> '01'
FROM Branches;
-- Careful: 'SHV01' -> LEFT 2 = 'SH'. Better for codes of different length:
SELECT BranchCode,
       LEFT(BranchCode, LEN(BranchCode) - 2) AS Region   -- 'SHV01' -> 'SHV'
FROM Branches;

-- 4) SUBSTRING(text, start, how many)
SELECT FirstName, Phone,
       SUBSTRING(Phone, 1, 3) AS Prefix    -- '017 328 715' -> '017'
FROM Customers
WHERE Phone IS NOT NULL;

-- 5) CONCAT and +
SELECT FirstName, LastName,
       CONCAT(FirstName, ' ', LastName)   AS FullName,     -- 'Sovann Ouk'
       UPPER(LastName) + ', ' + FirstName AS FormalName    -- 'OUK, Sovann'
FROM Customers;

-- 6) REPLACE and TRIM
SELECT Phone,
       REPLACE(Phone, ' ', '') AS CleanPhone               -- '017328715'
FROM Customers
WHERE Phone IS NOT NULL;

SELECT TRIM('   Sok Dara   ')  AS Trimmed,     -- 'Sok Dara'
       LTRIM('   Sok')         AS LeftOnly,    -- 'Sok'
       RTRIM('Sok   ')         AS RightOnly;   -- 'Sok'
-- Note: TRIM needs SQL Server 2017 or newer (LTRIM/RTRIM work everywhere)

-- 7) CHARINDEX: position of a character
SELECT Email,
       CHARINDEX('@', Email)                  AS AtPosition,   -- 13
       LEFT(Email, CHARINDEX('@', Email) - 1) AS UserName      -- 'chenda.mao13'
FROM Customers
WHERE Email IS NOT NULL;

-- 8) Functions in WHERE
SELECT BranchCode, BranchName
FROM Branches
WHERE LEFT(BranchCode, 2) = 'PP';          -- 3 Phnom Penh branches

SELECT FirstName, LastName
FROM Customers
WHERE LEN(FirstName) >= 9;                 -- 6 rows

/* =====================================================================
   EXERCISE
   1. Show each ProductName in CAPITALS, with its length.
   2. How many customers have a Phone starting with '09'?
   3. From Branches, make one column like 'PP01 - Phnom Penh Main'.
   ===================================================================== */

-- ANSWER 1  (5 rows: 'MICRO BUSINESS LOAN' = 19, 'SME LOAN' = 8, ...)
SELECT UPPER(ProductName) AS Product,
       LEN(ProductName)   AS Length
FROM Products;

-- ANSWER 2: 19 customers
SELECT *
FROM Customers
WHERE LEFT(Phone, 2) = '09';      -- or: WHERE Phone LIKE '09%'

-- ANSWER 3  (8 rows)
SELECT CONCAT(BranchCode, ' - ', BranchName) AS Branch
FROM Branches;
