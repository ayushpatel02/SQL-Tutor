import '../models/enums.dart';
import '../models/topic.dart';

const List<Topic> allTopics = [
  // ── INTERMEDIATE ──────────────────────────────────────────────────────────

  // Advanced Queries
  Topic(
    id: 'complex-joins',
    tier: Tier.intermediate,
    category: 'Advanced Queries',
    title: 'Complex JOINs',
    summary:
        'JOINs combine rows from two or more tables based on a related column. '
        'Beyond INNER JOIN, SQL Server supports LEFT, RIGHT, FULL OUTER, CROSS, and SELF JOINs — '
        'each returning a different subset of matching and non-matching rows.',
    referenceUrls: [
      'https://www.tutorialspoint.com/sql/sql-left-joins.htm',
      'https://www.tutorialspoint.com/sql/sql-right-joins.htm',
      'https://www.tutorialspoint.com/sql/sql-cross-join.htm',
      'https://www.tutorialspoint.com/sql/sql-full-joins.htm',
      'https://www.tutorialspoint.com/sql/sql-self-joins.htm',
    ],
    order: 1,
    examples: [
      CodeExample(
        caption: 'LEFT JOIN — keep all departments, show NULL for no employees',
        code: '''SELECT d.DeptName, e.Name
FROM Departments d
LEFT JOIN Employees e ON d.DeptId = e.DeptId;''',
      ),
      CodeExample(
        caption: 'SELF JOIN — find each employee\'s manager',
        code: '''SELECT e.Name AS Employee, m.Name AS Manager
FROM Employees e
LEFT JOIN Employees m ON e.ManagerId = m.EmpId;''',
      ),
    ],
  ),

  Topic(
    id: 'subqueries',
    tier: Tier.intermediate,
    category: 'Advanced Queries',
    title: 'Subqueries & Nested Queries',
    summary:
        'A subquery is a SELECT statement nested inside another query. '
        'It can appear in the SELECT, FROM, or WHERE clause. '
        'Subqueries in WHERE let you filter rows based on aggregate results or sets from another table.',
    referenceUrls: [
      'https://www.tutorialspoint.com/sql/sql-sub-queries.htm',
    ],
    order: 2,
    examples: [
      CodeExample(
        caption: 'Subquery in WHERE — employees earning above average',
        code: '''SELECT Name, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);''',
      ),
      CodeExample(
        caption: 'Subquery in FROM — inline derived table',
        code: '''SELECT dept_stats.DeptId, dept_stats.AvgSal
FROM (
  SELECT DeptId, AVG(Salary) AS AvgSal
  FROM Employees
  GROUP BY DeptId
) AS dept_stats
WHERE dept_stats.AvgSal > 60000;''',
      ),
    ],
  ),

  Topic(
    id: 'group-by-having',
    tier: Tier.intermediate,
    category: 'Advanced Queries',
    title: 'GROUP BY & HAVING',
    summary:
        'GROUP BY collapses multiple rows sharing the same column value into one summary row. '
        'Aggregate functions (COUNT, SUM, AVG, MIN, MAX) then operate on each group. '
        'HAVING filters groups after aggregation — WHERE filters rows before grouping.',
    referenceUrls: [
      'https://www.geeksforgeeks.org/sql-group-by/',
      'https://www.geeksforgeeks.org/sql-having-clause-with-examples/',
    ],
    order: 3,
    examples: [
      CodeExample(
        caption: 'Count employees per department',
        code: '''SELECT DeptId, COUNT(*) AS HeadCount
FROM Employees
GROUP BY DeptId;''',
      ),
      CodeExample(
        caption: 'HAVING — only departments with more than 3 employees',
        code: '''SELECT DeptId, COUNT(*) AS HeadCount
FROM Employees
GROUP BY DeptId
HAVING COUNT(*) > 3;''',
      ),
    ],
  ),

  Topic(
    id: 'correlated-subqueries',
    tier: Tier.intermediate,
    category: 'Advanced Queries',
    title: 'Correlated vs Non-Correlated Subqueries',
    summary:
        'A non-correlated subquery runs once and its result is reused by the outer query. '
        'A correlated subquery references columns from the outer query, '
        'causing it to re-execute for every row the outer query processes — powerful but potentially slow.',
    referenceUrls: [
      'https://docs.vertica.com/23.3.x/en/data-analysis/queries/subqueries/noncorrelated-and-correlated-subqueries/',
    ],
    order: 4,
    examples: [
      CodeExample(
        caption: 'Correlated — employees earning more than their dept average',
        code: '''SELECT e.Name, e.Salary
FROM Employees e
WHERE e.Salary > (
  SELECT AVG(e2.Salary)
  FROM Employees e2
  WHERE e2.DeptId = e.DeptId
);''',
      ),
      CodeExample(
        caption: 'Non-correlated — runs once',
        code: '''SELECT Name FROM Employees
WHERE DeptId IN (SELECT DeptId FROM Departments WHERE Location = 'London');''',
      ),
    ],
  ),

  Topic(
    id: 'ctes',
    tier: Tier.intermediate,
    category: 'Advanced Queries',
    title: 'Common Table Expressions (CTEs)',
    summary:
        'A CTE (WITH clause) defines a named temporary result set that exists for the duration of a single query. '
        'CTEs improve readability, allow reuse within the query, '
        'and are the foundation for recursive queries.',
    referenceUrls: [
      'https://www.tpointtech.com/common-table-expression-in-sql-server',
    ],
    order: 5,
    examples: [
      CodeExample(
        caption: 'CTE to find top earners per department',
        code: '''WITH DeptAvg AS (
  SELECT DeptId, AVG(Salary) AS AvgSal
  FROM Employees
  GROUP BY DeptId
)
SELECT e.Name, e.Salary, da.AvgSal
FROM Employees e
JOIN DeptAvg da ON e.DeptId = da.DeptId
WHERE e.Salary > da.AvgSal;''',
      ),
      CodeExample(
        caption: 'Multiple CTEs in one query',
        code: '''WITH
  HighEarners AS (SELECT * FROM Employees WHERE Salary > 80000),
  LargeDepts  AS (SELECT DeptId FROM Employees GROUP BY DeptId HAVING COUNT(*) > 3)
SELECT h.Name FROM HighEarners h
WHERE h.DeptId IN (SELECT DeptId FROM LargeDepts);''',
      ),
    ],
  ),

  Topic(
    id: 'window-functions',
    tier: Tier.intermediate,
    category: 'Advanced Queries',
    title: 'Window Functions',
    summary:
        'Window functions (ROW_NUMBER, RANK, DENSE_RANK, SUM, AVG …) compute a value across a set of rows '
        'related to the current row — without collapsing them like GROUP BY. '
        'OVER(PARTITION BY … ORDER BY …) defines the window.',
    referenceUrls: [
      'https://www.datacamp.com/cheat-sheet/sql-window-functions-cheat-sheet',
    ],
    order: 6,
    examples: [
      CodeExample(
        caption: 'ROW_NUMBER — rank employees by salary within each dept',
        code: '''SELECT Name, DeptId, Salary,
       ROW_NUMBER() OVER (PARTITION BY DeptId ORDER BY Salary DESC) AS RowNum
FROM Employees;''',
      ),
      CodeExample(
        caption: 'Running total salary',
        code: '''SELECT Name, Salary,
       SUM(Salary) OVER (ORDER BY EmpId ROWS UNBOUNDED PRECEDING) AS RunningTotal
FROM Employees;''',
      ),
    ],
  ),

  // Data Integrity
  Topic(
    id: 'foreign-keys',
    tier: Tier.intermediate,
    category: 'Data Integrity',
    title: 'Foreign Keys & Referential Integrity',
    summary:
        'A foreign key is a column (or set of columns) that references the primary key of another table, '
        'enforcing referential integrity — SQL Server prevents inserting an orphan child row '
        'or deleting a parent row that still has children, unless cascades are configured.',
    referenceUrls: [
      'https://www.tpointtech.com/dbms-referential-integrity-constraint',
    ],
    order: 7,
    examples: [
      CodeExample(
        caption: 'Defining a foreign key with CASCADE DELETE',
        code: '''CREATE TABLE Orders (
  OrderId INT PRIMARY KEY,
  EmpId   INT NOT NULL,
  CONSTRAINT fk_orders_emp
    FOREIGN KEY (EmpId) REFERENCES Employees(EmpId)
    ON DELETE CASCADE
);''',
      ),
      CodeExample(
        caption: 'Checking for orphan rows before adding constraint',
        code: '''SELECT o.OrderId
FROM Orders o
WHERE NOT EXISTS (
  SELECT 1 FROM Employees e WHERE e.EmpId = o.EmpId
);''',
      ),
    ],
  ),

  // Performance Tuning
  Topic(
    id: 'indexes-performance',
    tier: Tier.intermediate,
    category: 'Performance Tuning',
    title: 'Indexes for Performance',
    summary:
        'An index is an on-disk structure that speeds up data retrieval. '
        'A clustered index defines the physical row order (one per table); '
        'non-clustered indexes create separate lookup structures. '
        'Choosing the right index columns dramatically reduces query scan cost.',
    referenceUrls: [
      'https://www.atlassian.com/data/sql/how-indexing-works',
    ],
    order: 8,
    examples: [
      CodeExample(
        caption: 'Creating a non-clustered index on Salary',
        code: '''CREATE NONCLUSTERED INDEX IX_Employees_Salary
  ON Employees (Salary DESC)
  INCLUDE (Name, DeptId);''',
      ),
      CodeExample(
        caption: 'Composite index for a common WHERE + ORDER BY pattern',
        code: '''CREATE INDEX IX_Emp_Dept_Hire
  ON Employees (DeptId, HireDate DESC);''',
      ),
    ],
  ),

  Topic(
    id: 'execution-plans',
    tier: Tier.intermediate,
    category: 'Performance Tuning',
    title: 'Execution Plans',
    summary:
        'An execution plan shows the sequence of operations SQL Server chooses to execute a query — '
        'table scans, index seeks, hash joins, sort operations — and their estimated costs. '
        'Reading plans helps identify expensive operators and missing indexes.',
    referenceUrls: [
      'https://www.acceldata.io/blog/query-execution-plan-a-guide-to-sql-efficiency',
    ],
    order: 9,
    examples: [
      CodeExample(
        caption: 'Display an estimated execution plan (SSMS shortcut: Ctrl+L)',
        code: '''SET SHOWPLAN_ALL ON;
GO
SELECT * FROM Employees WHERE DeptId = 2;
GO
SET SHOWPLAN_ALL OFF;''',
      ),
      CodeExample(
        caption: 'Enable actual plan for a running query',
        code: '''SET STATISTICS IO ON;
SET STATISTICS TIME ON;
SELECT e.Name, d.DeptName
FROM Employees e JOIN Departments d ON e.DeptId = d.DeptId;''',
      ),
    ],
  ),

  Topic(
    id: 'query-optimization',
    tier: Tier.intermediate,
    category: 'Performance Tuning',
    title: 'Query Optimization',
    summary:
        'Query optimization means rewriting or hinting SQL so the engine picks efficient plans. '
        'Key practices: avoid SELECT *, use SARGable WHERE predicates (no functions on indexed columns), '
        'prefer JOINs over correlated subqueries, and keep statistics up to date.',
    referenceUrls: [
      'https://www.geeksforgeeks.org/best-practices-for-sql-query-optimizations/',
    ],
    order: 10,
    examples: [
      CodeExample(
        caption: 'Non-SARGable vs SARGable predicate',
        code: '''-- ❌ Non-SARGable: function prevents index seek
SELECT * FROM Employees WHERE YEAR(HireDate) = 2020;

-- ✅ SARGable: index seek possible
SELECT * FROM Employees
WHERE HireDate >= '2020-01-01' AND HireDate < '2021-01-01';''',
      ),
      CodeExample(
        caption: 'Replace correlated subquery with JOIN for better plan',
        code: '''-- JOIN is usually faster than per-row correlated lookup
SELECT e.Name, d.DeptName
FROM Employees e
JOIN Departments d ON e.DeptId = d.DeptId;''',
      ),
    ],
  ),

  Topic(
    id: 'sql-agent',
    tier: Tier.intermediate,
    category: 'Performance Tuning',
    title: 'SQL Server Agent & Job Scheduling',
    summary:
        'SQL Server Agent is a Windows service that runs scheduled jobs — T-SQL scripts, SSIS packages, '
        'PowerShell commands — at defined times or in response to alerts. '
        'Jobs consist of steps, schedules, and notification actions.',
    referenceUrls: [
      'https://learn.microsoft.com/en-us/ssms/agent/schedule-a-job?tabs=ssms',
    ],
    order: 11,
    examples: [
      CodeExample(
        caption: 'Creating a simple Agent job via T-SQL',
        code: '''EXEC msdb.dbo.sp_add_job @job_name = 'NightlyArchive';
EXEC msdb.dbo.sp_add_jobstep
  @job_name = 'NightlyArchive',
  @step_name = 'Archive old rows',
  @command = 'DELETE FROM Logs WHERE LogDate < DATEADD(month, -3, GETDATE())';
EXEC msdb.dbo.sp_add_schedule
  @schedule_name = 'Daily 2AM',
  @freq_type = 4, @freq_interval = 1,
  @active_start_time = 020000;
EXEC msdb.dbo.sp_attach_schedule
  @job_name = 'NightlyArchive', @schedule_name = 'Daily 2AM';''',
      ),
    ],
  ),

  // Stored Procedures & Functions
  Topic(
    id: 'stored-procedures',
    tier: Tier.intermediate,
    category: 'Stored Procedures & Functions',
    title: 'Stored Procedures',
    summary:
        'A stored procedure is a named, precompiled block of T-SQL that lives in the database. '
        'It accepts input/output parameters, encapsulates business logic, '
        'improves performance through plan reuse, and tightens security by granting EXECUTE rather than direct table access.',
    referenceUrls: [
      'https://www.geeksforgeeks.org/what-is-stored-procedures-in-sql/',
    ],
    order: 12,
    examples: [
      CodeExample(
        caption: 'Creating and calling a stored procedure',
        code: '''CREATE PROCEDURE GetEmployeesByDept
  @DeptId INT
AS
BEGIN
  SET NOCOUNT ON;
  SELECT EmpId, Name, Salary
  FROM Employees
  WHERE DeptId = @DeptId;
END;

-- Call it:
EXEC GetEmployeesByDept @DeptId = 2;''',
      ),
      CodeExample(
        caption: 'Output parameter',
        code: '''CREATE PROCEDURE GetHeadCount
  @DeptId INT,
  @Count  INT OUTPUT
AS
BEGIN
  SELECT @Count = COUNT(*) FROM Employees WHERE DeptId = @DeptId;
END;''',
      ),
    ],
  ),

  Topic(
    id: 'user-defined-functions',
    tier: Tier.intermediate,
    category: 'Stored Procedures & Functions',
    title: 'User-Defined Functions',
    summary:
        'UDFs come in three flavours: scalar (return one value), '
        'inline table-valued (return a table, used like a parameterised view), '
        'and multi-statement table-valued. Scalar UDFs called in WHERE can harm performance; '
        'inline TVFs are generally preferred.',
    referenceUrls: [
      'https://www.tpointtech.com/sql-server-functions',
    ],
    order: 13,
    examples: [
      CodeExample(
        caption: 'Scalar UDF — annual salary',
        code: '''CREATE FUNCTION dbo.AnnualSalary (@MonthlySalary INT)
RETURNS INT
AS
BEGIN
  RETURN @MonthlySalary * 12;
END;

-- Usage:
SELECT Name, dbo.AnnualSalary(Salary) AS AnnualPay FROM Employees;''',
      ),
      CodeExample(
        caption: 'Inline table-valued function',
        code: '''CREATE FUNCTION dbo.GetDeptEmployees (@DeptId INT)
RETURNS TABLE
AS
RETURN (
  SELECT EmpId, Name, Salary
  FROM Employees WHERE DeptId = @DeptId
);

-- Usage:
SELECT * FROM dbo.GetDeptEmployees(1);''',
      ),
    ],
  ),

  // Transactions & Concurrency
  Topic(
    id: 'transaction-management',
    tier: Tier.intermediate,
    category: 'Transactions & Concurrency',
    title: 'Transaction Management',
    summary:
        'A transaction is a unit of work that is either fully committed or fully rolled back (ACID). '
        'T-SQL uses BEGIN TRANSACTION, COMMIT, and ROLLBACK. '
        'Implicit transactions are auto-committed; explicit transactions give full control.',
    referenceUrls: [
      'https://www.geeksforgeeks.org/transaction-management/',
    ],
    order: 14,
    examples: [
      CodeExample(
        caption: 'Explicit transaction with rollback on error',
        code: '''BEGIN TRANSACTION;
  UPDATE Employees SET Salary = Salary * 1.10 WHERE DeptId = 1;
  UPDATE Departments SET Location = 'Remote' WHERE DeptId = 1;

  IF @@ERROR <> 0
    ROLLBACK TRANSACTION;
  ELSE
    COMMIT TRANSACTION;''',
      ),
      CodeExample(
        caption: 'SAVEPOINT — partial rollback',
        code: '''BEGIN TRANSACTION;
  INSERT INTO Employees VALUES (100, 'Alice', 1, 70000, '2024-01-01', NULL);
  SAVE TRANSACTION sp1;
  INSERT INTO Employees VALUES (101, 'Bob', 99, 60000, '2024-01-01', NULL); -- bad DeptId
  ROLLBACK TRANSACTION sp1;
COMMIT TRANSACTION;''',
      ),
    ],
  ),

  Topic(
    id: 'isolation-levels',
    tier: Tier.intermediate,
    category: 'Transactions & Concurrency',
    title: 'Isolation Levels',
    summary:
        'Isolation levels control how one transaction sees changes made by concurrent transactions. '
        'SQL Server supports READ UNCOMMITTED, READ COMMITTED (default), REPEATABLE READ, '
        'SNAPSHOT, and SERIALIZABLE — each making a different trade-off between consistency and concurrency.',
    referenceUrls: [
      'https://www.geeksforgeeks.org/transaction-isolation-levels-dbms/',
    ],
    order: 15,
    examples: [
      CodeExample(
        caption: 'Setting isolation level for a session',
        code: '''SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
BEGIN TRANSACTION;
  SELECT * FROM Employees WHERE DeptId = 2;
COMMIT;''',
      ),
      CodeExample(
        caption: 'READ UNCOMMITTED — allows dirty reads',
        code: '''SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT * FROM Employees; -- may see uncommitted changes''',
      ),
    ],
  ),

  Topic(
    id: 'locks-deadlocks',
    tier: Tier.intermediate,
    category: 'Transactions & Concurrency',
    title: 'Locks & Deadlocks',
    summary:
        'SQL Server uses shared (S), exclusive (X), update (U) and intent locks to manage concurrent access. '
        'A deadlock occurs when two sessions each hold a lock the other needs. '
        'SQL Server automatically detects and kills one victim; the application must retry.',
    referenceUrls: [
      'https://learn.microsoft.com/en-us/sql/relational-databases/sql-server-deadlocks-guide?view=sql-server-ver16',
    ],
    order: 16,
    examples: [
      CodeExample(
        caption: 'Using NOLOCK hint (READ UNCOMMITTED table hint)',
        code: '''SELECT * FROM Employees WITH (NOLOCK)
WHERE DeptId = 1; -- avoids shared lock; may read dirty data''',
      ),
      CodeExample(
        caption: 'Detecting current locks via DMV',
        code: '''SELECT resource_type, request_mode, request_status
FROM sys.dm_tran_locks
WHERE request_session_id = @@SPID;''',
      ),
    ],
  ),

  // Advanced Data Manipulation
  Topic(
    id: 'merge-statements',
    tier: Tier.intermediate,
    category: 'Advanced Data Manipulation',
    title: 'MERGE Statements',
    summary:
        'MERGE combines INSERT, UPDATE, and DELETE into one atomic statement. '
        'It compares a source dataset to a target table using an ON condition, '
        'then performs different DML operations depending on whether a row matches, is new, or is absent.',
    referenceUrls: [
      'https://www.tpointtech.com/sql-server-merge',
    ],
    order: 17,
    examples: [
      CodeExample(
        caption: 'MERGE — upsert employees from a staging table',
        code: '''MERGE Employees AS target
USING EmployeesStaging AS source
  ON target.EmpId = source.EmpId
WHEN MATCHED THEN
  UPDATE SET target.Salary = source.Salary
WHEN NOT MATCHED BY TARGET THEN
  INSERT (EmpId, Name, DeptId, Salary, HireDate)
  VALUES (source.EmpId, source.Name, source.DeptId, source.Salary, source.HireDate)
WHEN NOT MATCHED BY SOURCE THEN
  DELETE;''',
      ),
    ],
  ),

  Topic(
    id: 'bulk-operations',
    tier: Tier.intermediate,
    category: 'Advanced Data Manipulation',
    title: 'Bulk Insert / Update',
    summary:
        'BULK INSERT loads large volumes of data from a flat file into a table with minimal logging. '
        'bcp (Bulk Copy Program) is the command-line equivalent. '
        'For programmatic bulk loads, SqlBulkCopy (.NET) and OPENROWSET(BULK …) are alternatives.',
    referenceUrls: [
      'https://learn.microsoft.com/en-us/sql/t-sql/statements/bulk-insert-transact-sql?view=sql-server-ver16',
    ],
    order: 18,
    examples: [
      CodeExample(
        caption: 'BULK INSERT from a CSV file',
        code: '''BULK INSERT Employees
FROM 'C:\\Data\\employees.csv'
WITH (
  FIELDTERMINATOR = ',',
  ROWTERMINATOR   = '\\n',
  FIRSTROW        = 2,
  TABLOCK
);''',
      ),
    ],
  ),

  // ── ADVANCED ──────────────────────────────────────────────────────────────

  // Complex Querying & Optimization
  Topic(
    id: 'advanced-window-functions',
    tier: Tier.advanced,
    category: 'Complex Querying & Optimization',
    title: 'Advanced Window Functions',
    summary:
        'LEAD and LAG access the next or previous row without a self-join. '
        'CUME_DIST and PERCENT_RANK calculate relative position within a window. '
        'FIRST_VALUE / LAST_VALUE return the first or last value in the window frame.',
    referenceUrls: [
      'https://www.datacamp.com/cheat-sheet/sql-window-functions-cheat-sheet',
    ],
    order: 1,
    examples: [
      CodeExample(
        caption: 'LAG — compare each employee\'s salary to the previous row',
        code: '''SELECT Name, Salary,
       LAG(Salary) OVER (ORDER BY Salary) AS PrevSalary,
       Salary - LAG(Salary) OVER (ORDER BY Salary) AS Diff
FROM Employees;''',
      ),
      CodeExample(
        caption: 'CUME_DIST — cumulative distribution of salaries',
        code: '''SELECT Name, Salary,
       CUME_DIST() OVER (ORDER BY Salary) AS CumeDist
FROM Employees;''',
      ),
    ],
  ),

  Topic(
    id: 'recursive-ctes',
    tier: Tier.advanced,
    category: 'Complex Querying & Optimization',
    title: 'Recursive CTEs',
    summary:
        'A recursive CTE references itself to traverse hierarchical data (org charts, bill of materials). '
        'It has an anchor member (base case) and a recursive member, '
        'joined by UNION ALL. MAXRECURSION controls the depth limit.',
    referenceUrls: [
      'https://www.geeksforgeeks.org/recursive-cte-in-sql-server/',
    ],
    order: 2,
    examples: [
      CodeExample(
        caption: 'Recursive CTE — employee hierarchy',
        code: '''WITH OrgTree AS (
  -- Anchor: top-level employees (no manager)
  SELECT EmpId, Name, ManagerId, 0 AS Level
  FROM Employees WHERE ManagerId IS NULL
  UNION ALL
  -- Recursive: direct reports
  SELECT e.EmpId, e.Name, e.ManagerId, ot.Level + 1
  FROM Employees e
  INNER JOIN OrgTree ot ON e.ManagerId = ot.EmpId
)
SELECT * FROM OrgTree
OPTION (MAXRECURSION 10);''',
      ),
    ],
  ),

  Topic(
    id: 'pivot-unpivot',
    tier: Tier.advanced,
    category: 'Complex Querying & Optimization',
    title: 'PIVOT / UNPIVOT',
    summary:
        'PIVOT rotates rows into columns — turning category values into column headings with aggregated data. '
        'UNPIVOT reverses the operation, normalising wide tables back to tall/narrow format. '
        'Dynamic PIVOT builds the column list at runtime using string concatenation.',
    referenceUrls: [
      'https://www.geeksforgeeks.org/pivot-and-unpivot-in-sql/',
    ],
    order: 3,
    examples: [
      CodeExample(
        caption: 'PIVOT — headcount by department as columns',
        code: '''SELECT *
FROM (
  SELECT DeptId, EmpId FROM Employees
) AS src
PIVOT (
  COUNT(EmpId) FOR DeptId IN ([1],[2],[3],[4])
) AS pvt;''',
      ),
    ],
  ),

  // Advanced Performance Tuning
  Topic(
    id: 'advanced-indexing',
    tier: Tier.advanced,
    category: 'Advanced Performance Tuning',
    title: 'Advanced Indexing Strategies',
    summary:
        'Beyond basic non-clustered indexes: covering indexes (INCLUDE columns), '
        'filtered indexes (WHERE predicate), columnstore indexes for analytics, '
        'and index fragmentation management (REBUILD vs REORGANIZE).',
    referenceUrls: [
      'https://www.atlassian.com/data/sql/how-indexing-works',
    ],
    order: 4,
    examples: [
      CodeExample(
        caption: 'Filtered index — only index active employees',
        code: '''CREATE NONCLUSTERED INDEX IX_Employees_Active
  ON Employees (HireDate)
  WHERE ManagerId IS NOT NULL;''',
      ),
      CodeExample(
        caption: 'Columnstore index for analytics queries',
        code: '''CREATE NONCLUSTERED COLUMNSTORE INDEX CCI_Employees
  ON Employees (DeptId, Salary, HireDate);''',
      ),
    ],
  ),

  Topic(
    id: 'batch-processing',
    tier: Tier.advanced,
    category: 'Advanced Performance Tuning',
    title: 'Batch Processing on Large Datasets',
    summary:
        'Processing millions of rows in one statement holds locks and fills the log. '
        'Chunking with a WHILE loop or deleting/updating in batches reduces blocking, '
        'keeps transactions short, and allows incremental progress.',
    referenceUrls: [
      'https://hevodata.com/learn/sql-batch-processing/',
    ],
    order: 5,
    examples: [
      CodeExample(
        caption: 'Delete in batches of 1000 to avoid log explosion',
        code: '''DECLARE @Rows INT = 1;
WHILE @Rows > 0
BEGIN
  DELETE TOP (1000) FROM AuditLog
  WHERE LogDate < DATEADD(year, -2, GETDATE());
  SET @Rows = @@ROWCOUNT;
END;''',
      ),
    ],
  ),

  Topic(
    id: 'partitioning',
    tier: Tier.advanced,
    category: 'Advanced Performance Tuning',
    title: 'Partitioning Tables & Indexes',
    summary:
        'Table partitioning divides a large table into smaller, manageable horizontal slices '
        'based on a partition key (e.g. year). SQL Server can eliminate partitions at query time, '
        'enabling fast range scans and faster data archiving (partition switching).',
    referenceUrls: [
      'https://learn.microsoft.com/en-us/sql/relational-databases/partitions/partitioned-tables-and-indexes?view=sql-server-ver16',
    ],
    order: 6,
    examples: [
      CodeExample(
        caption: 'Create a partition function and scheme by year',
        code: '''CREATE PARTITION FUNCTION pf_Year (INT)
  AS RANGE RIGHT FOR VALUES (2020, 2021, 2022, 2023);

CREATE PARTITION SCHEME ps_Year
  AS PARTITION pf_Year ALL TO ([PRIMARY]);''',
      ),
    ],
  ),

  Topic(
    id: 'execution-plans-deep',
    tier: Tier.advanced,
    category: 'Advanced Performance Tuning',
    title: 'Execution Plans (Deep Dive)',
    summary:
        'Advanced plan reading: understanding operator costs, row-count estimation errors, '
        'Nested Loops vs Hash Match vs Merge Join selection, key lookups, '
        'and plan guides / USE PLAN hints to force a specific plan.',
    referenceUrls: [
      'https://www.sqlshack.com/explore-the-secrets-of-sql-server-execution-plans/',
    ],
    order: 7,
    examples: [
      CodeExample(
        caption: 'Force a specific plan with USE PLAN hint',
        code: '''SELECT Name FROM Employees
WHERE Salary > 70000
OPTION (USE PLAN N\'<ShowPlanXML>...</ShowPlanXML>\');''',
      ),
      CodeExample(
        caption: 'Find missing index suggestions from the plan cache',
        code: '''SELECT * FROM sys.dm_db_missing_index_details
WHERE database_id = DB_ID();''',
      ),
    ],
  ),

  // Security
  Topic(
    id: 'encryption-masking',
    tier: Tier.advanced,
    category: 'Security',
    title: 'Encryption & Data Masking',
    summary:
        'Transparent Data Encryption (TDE) encrypts the database at rest. '
        'Always Encrypted protects column data even from DBAs. '
        'Dynamic Data Masking presents obfuscated data to unprivileged users without changing stored values.',
    referenceUrls: [
      'https://learn.microsoft.com/en-us/sql/relational-databases/security/encryption/sql-server-encryption?view=sql-server-ver16',
      'https://learn.microsoft.com/en-us/sql/relational-databases/security/dynamic-data-masking?view=sql-server-ver16',
    ],
    order: 8,
    examples: [
      CodeExample(
        caption: 'Add a dynamic data mask to an email column',
        code: '''ALTER TABLE Employees
  ADD Email NVARCHAR(100) MASKED WITH (FUNCTION = 'email()');

-- Unmasked for sysadmin; masked for other users:
-- aXXXXX@XXXXX.com''',
      ),
    ],
  ),

  Topic(
    id: 'roles-permissions',
    tier: Tier.advanced,
    category: 'Security',
    title: 'Roles & Permissions',
    summary:
        'SQL Server security uses principals (logins, users, roles) and securables (databases, schemas, tables). '
        'GRANT / DENY / REVOKE control object-level permissions. '
        'Fixed database roles (db_datareader, db_datawriter) and custom roles simplify permission management.',
    referenceUrls: [
      'https://learn.microsoft.com/en-us/fabric/database/sql/configure-sql-access-controls',
    ],
    order: 9,
    examples: [
      CodeExample(
        caption: 'Create a role and grant SELECT on a schema',
        code: '''CREATE ROLE ReportReader;
GRANT SELECT ON SCHEMA::dbo TO ReportReader;
ALTER ROLE ReportReader ADD MEMBER [domain\\alice];''',
      ),
    ],
  ),

  // Advanced Transactions & Error Handling
  Topic(
    id: 'try-catch',
    tier: Tier.advanced,
    category: 'Advanced Transactions & Error Handling',
    title: 'TRY...CATCH',
    summary:
        'T-SQL structured error handling wraps risky statements in BEGIN TRY…END TRY. '
        'If an error occurs, control jumps to BEGIN CATCH…END CATCH. '
        'Inside CATCH, ERROR_NUMBER(), ERROR_MESSAGE(), and ERROR_SEVERITY() expose the error details.',
    referenceUrls: [
      'https://learn.microsoft.com/en-us/sql/t-sql/language-elements/try-catch-transact-sql?view=sql-server-ver16',
    ],
    order: 10,
    examples: [
      CodeExample(
        caption: 'TRY...CATCH with ROLLBACK',
        code: '''BEGIN TRY
  BEGIN TRANSACTION;
    INSERT INTO Employees VALUES (1, 'Duplicate', 1, 50000, '2024-01-01', NULL);
  COMMIT TRANSACTION;
END TRY
BEGIN CATCH
  IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
  SELECT ERROR_NUMBER() AS ErrNum, ERROR_MESSAGE() AS ErrMsg;
END CATCH;''',
      ),
      CodeExample(
        caption: 'Re-raising an error with THROW',
        code: '''BEGIN CATCH
  THROW; -- re-raise original error to caller
END CATCH;''',
      ),
    ],
  ),

  // Database Management
  Topic(
    id: 'backup-recovery',
    tier: Tier.advanced,
    category: 'Database Management',
    title: 'Backup & Recovery',
    summary:
        'SQL Server supports Full, Differential, and Transaction Log backups. '
        'A restore sequence for point-in-time recovery requires the full backup, '
        'the latest differential, then all subsequent log backups with NORECOVERY / RECOVERY.',
    referenceUrls: [
      'https://learn.microsoft.com/en-us/sql/relational-databases/backup-restore/back-up-and-restore-of-sql-server-databases?view=sql-server-ver16',
    ],
    order: 11,
    examples: [
      CodeExample(
        caption: 'Full and differential backup',
        code: '''-- Full backup
BACKUP DATABASE MyDB TO DISK = 'C:\\Backups\\MyDB_Full.bak'
  WITH FORMAT, INIT, NAME = 'Full Backup';

-- Differential backup
BACKUP DATABASE MyDB TO DISK = 'C:\\Backups\\MyDB_Diff.bak'
  WITH DIFFERENTIAL, INIT;''',
      ),
    ],
  ),

  Topic(
    id: 'profiler-extended-events',
    tier: Tier.advanced,
    category: 'Database Management',
    title: 'Profiler & Extended Events',
    summary:
        'SQL Server Profiler (deprecated but still used) captures server-side traces. '
        'Extended Events is the modern, lightweight replacement: '
        'sessions capture events (sql_statement_completed, deadlock_graph) with minimal overhead, '
        'storing to ring buffer or file target.',
    referenceUrls: [
      'https://learn.microsoft.com/en-us/sql/relational-databases/performance/server-performance-and-activity-monitoring?view=sql-server-ver16',
    ],
    order: 12,
    examples: [
      CodeExample(
        caption: 'Create an Extended Events session to capture slow queries',
        code: '''CREATE EVENT SESSION SlowQueries ON SERVER
ADD EVENT sqlserver.sql_statement_completed (
  WHERE duration > 1000000  -- > 1 second (microseconds)
)
ADD TARGET package0.ring_buffer;

ALTER EVENT SESSION SlowQueries ON SERVER STATE = START;''',
      ),
    ],
  ),
];
