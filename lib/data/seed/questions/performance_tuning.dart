import '../../models/enums.dart';
import '../../models/question.dart';

const List<Question> performanceTuningQuestions = [
  // ── indexes-performance ───────────────────────────────────────────────────
  Question(
    id: 'idx-001',
    topicId: 'indexes-performance',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'How many clustered indexes can a SQL Server table have?',
    options: ['0', '1', '999', 'Unlimited'],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'A clustered index defines the physical order of rows on disk, so a table can have at most one. A table without a clustered index is called a heap.',
  ),
  Question(
    id: 'idx-002',
    topicId: 'indexes-performance',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'What is the purpose of the INCLUDE clause when creating a non-clustered index?',
    options: [
      'It adds additional key columns to the index sort order',
      'It adds non-key columns to the index leaf level to avoid key lookups',
      'It restricts the index to a subset of rows',
      'It forces the query optimizer to use the index',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'INCLUDE adds columns to the leaf nodes of the index without making them part of the sort key. This creates a covering index, eliminating key lookups for queries that need those columns.',
  ),
  Question(
    id: 'idx-003',
    topicId: 'indexes-performance',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Fill in the keyword to create a non-clustered index:\n\n'
        'CREATE ____ INDEX IX_Emp_Salary ON Employees (Salary DESC);',
    blanks: ['NONCLUSTERED'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'NONCLUSTERED is the keyword for a secondary index. You can create up to 999 non-clustered indexes per table in SQL Server.',
  ),
  Question(
    id: 'idx-004',
    topicId: 'indexes-performance',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'Which scenario is most likely to benefit from adding an index?',
    options: [
      'An INSERT-heavy table with few reads',
      'A table with 100 rows queried once a day',
      'A large table queried frequently with equality or range filters on the indexed column',
      'A table used only for full-table scans',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Indexes speed up reads with selective WHERE predicates on large tables. They hurt write performance (INSERT/UPDATE/DELETE must maintain the index), so they\'re most valuable for read-heavy, large datasets.',
  ),

  // ── execution-plans ───────────────────────────────────────────────────────
  Question(
    id: 'ep-001',
    topicId: 'execution-plans',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'In SQL Server Management Studio, what keyboard shortcut displays the estimated execution plan without running the query?',
    options: ['F5', 'Ctrl+E', 'Ctrl+L', 'Shift+F5'],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Ctrl+L (Display Estimated Execution Plan) shows the plan without executing the query. F5 / Ctrl+E executes the query (and shows actual plan if enabled).',
  ),
  Question(
    id: 'ep-002',
    topicId: 'execution-plans',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'In an execution plan, what does a "Table Scan" operator typically indicate?',
    options: [
      'The query is using an optimal index',
      'The table has no useful index for this query — all rows are being read',
      'The query is reading data from a temporary table',
      'The table is partitioned',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'A Table Scan reads every row in the table (or heap). It often signals a missing index for the queried columns, especially on large tables.',
  ),
  Question(
    id: 'ep-003',
    topicId: 'execution-plans',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'To enable I/O and time statistics for a query, run these before it:\n\n'
        'SET ____ IO ON;\n'
        'SET ____ TIME ON;',
    blanks: ['STATISTICS', 'STATISTICS'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'SET STATISTICS IO ON reports logical and physical reads. SET STATISTICS TIME ON reports CPU and elapsed time. Both appear in the Messages tab.',
  ),

  // ── query-optimization ────────────────────────────────────────────────────
  Question(
    id: 'qopt-001',
    topicId: 'query-optimization',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'What does "SARGable" mean in the context of query predicates?',
    options: [
      'The predicate sorts the result set',
      'The predicate can be evaluated by an index seek (Search ARGument ABLE)',
      'The predicate uses subqueries',
      'The predicate involves aggregate functions',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'SARGable (Search ARGument ABLE) predicates allow SQL Server to use an index seek. Applying a function to an indexed column (e.g. YEAR(HireDate) = 2020) is non-SARGable.',
  ),
  Question(
    id: 'qopt-002',
    topicId: 'query-optimization',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'Which of these WHERE clauses is non-SARGable (prevents an index seek on HireDate)?',
    options: [
      "WHERE HireDate >= '2020-01-01' AND HireDate < '2021-01-01'",
      "WHERE HireDate = '2020-06-15'",
      "WHERE YEAR(HireDate) = 2020",
      "WHERE HireDate BETWEEN '2020-01-01' AND '2020-12-31'",
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'YEAR(HireDate) wraps the column in a function, preventing the optimizer from performing an index seek on HireDate. Use a range predicate instead.',
  ),
  Question(
    id: 'qopt-003',
    topicId: 'query-optimization',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Replace the non-SARGable predicate with a SARGable equivalent:\n\n'
        '-- Original (non-SARGable):\n'
        'WHERE YEAR(HireDate) = 2020\n\n'
        '-- SARGable equivalent:\n'
        "WHERE HireDate >= '2020-01-01' AND HireDate ____ '2021-01-01'",
    blanks: ['<'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'A range predicate using < avoids a year-end ambiguity (BETWEEN includes Dec 31) and allows an index seek. < \'2021-01-01\' is equivalent to YEAR = 2020.',
  ),

  // ── sql-agent ─────────────────────────────────────────────────────────────
  Question(
    id: 'agent-001',
    topicId: 'sql-agent',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'SQL Server Agent is used primarily for which purpose?',
    options: [
      'Querying external databases',
      'Scheduling and automating recurring database tasks (jobs)',
      'Monitoring network traffic',
      'Encrypting stored procedures',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'SQL Server Agent runs scheduled jobs — maintenance plans, T-SQL scripts, SSIS packages — and responds to alerts.',
  ),
  Question(
    id: 'agent-002',
    topicId: 'sql-agent',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'A SQL Server Agent job is made up of which components? (Choose the most complete answer.)',
    options: [
      'Steps only',
      'Steps, schedules, and notifications/alerts',
      'Schedules and triggers only',
      'Triggers and stored procedures only',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'A job consists of one or more steps (units of work), one or more schedules (when to run), and optional notifications (email/pager on success or failure).',
  ),
  Question(
    id: 'agent-003',
    topicId: 'sql-agent',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'SQL Server Agent jobs are stored in the ____ system database.',
    blanks: ['msdb'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'The msdb database stores all Agent jobs, schedules, alerts, operators, and job history. Backing up msdb preserves your job definitions.',
  ),
];
