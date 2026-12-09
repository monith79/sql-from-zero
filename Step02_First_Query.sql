/* =====================================================================
   SQL from Zero  ·  Step 2 — Install SQL Server & SSMS
   ---------------------------------------------------------------------
   Run these after you connect to localhost.
   Windows: SSMS  ·  Mac: VS Code + SQL Server (mssql) extension
   Highlight one query and press F5 (Execute) to run just that one.
   ===================================================================== */

-- 1) Which SQL Server version did I install?
SELECT @@VERSION;

-- 2) Your first "hello"
SELECT 'Hello, SQL!' AS Message;

-- 3) Bonus: a few more things SQL Server can tell you
SELECT @@SERVERNAME   AS ServerName,     -- your computer / container name
       DB_NAME()      AS CurrentDatabase,-- usually "master" right after connecting
       GETDATE()      AS RightNow;       -- current date and time

-- 4) List the databases on your server
SELECT name, create_date
FROM sys.databases
ORDER BY name;

/* =====================================================================
   MAC ONLY — Terminal commands (not SQL, run these in Terminal)
   ---------------------------------------------------------------------
   Start SQL Server the first time:
     docker run --platform linux/amd64 \
       -e "ACCEPT_EULA=Y" \
       -e "MSSQL_SA_PASSWORD=YourStrong!Pass123" \
       -p 1433:1433 --name sql1 \
       -d mcr.microsoft.com/mssql/server:2022-latest

   Next time (after restarting your Mac):   docker start sql1
   Check that it is running:                docker ps
   Stop it:                                 docker stop sql1

   Change YourStrong!Pass123 to your own password: at least 8 characters
   with upper case, lower case, a number and a symbol.
   ===================================================================== */

/* =====================================================================
   EXERCISE
   1. Open Step01_What_is_SQL.sql
   2. Press F5 to run the whole file (it creates BankDemo + Loans)
   3. How many rows does  SELECT * FROM Loans;  return?

   ANSWER: 5 rows (LoanID 1001 to 1005).
   ===================================================================== */
