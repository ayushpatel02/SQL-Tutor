import '../../models/enums.dart';
import '../../models/question.dart';

const List<Question> advancedQueriesQuestions = [
  // ── complex-joins ────────────────────────────────────────────────────────
  Question(
    id: 'joins-001',
    topicId: 'complex-joins',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'Which JOIN type returns **all** rows from both tables, with NULLs where there is no match on either side?',
    options: [
      'INNER JOIN',
      'LEFT JOIN',
      'FULL OUTER JOIN',
      'CROSS JOIN',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'FULL OUTER JOIN returns all rows from both tables. Where no match exists, the missing side\'s columns are NULL.',
  ),
  Question(
    id: 'joins-002',
    topicId: 'complex-joins',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'You need to list all employees along with their manager\'s name. Some employees have no manager. Which JOIN is correct?',
    options: [
      'INNER JOIN Employees AS m ON e.ManagerId = m.EmpId',
      'LEFT JOIN Employees AS m ON e.ManagerId = m.EmpId',
      'RIGHT JOIN Employees AS m ON e.ManagerId = m.EmpId',
      'CROSS JOIN Employees AS m',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'A SELF LEFT JOIN keeps employees with no manager (ManagerId IS NULL). The manager name appears as NULL for top-level employees.',
  ),
  Question(
    id: 'joins-003',
    topicId: 'complex-joins',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Complete the query to list every department and the number of employees in it, including departments with zero staff:\n\n'
        'SELECT d.DeptName, COUNT(e.EmpId) AS EmpCount\n'
        'FROM Departments d\n'
        '____ JOIN Employees e ON d.DeptId = e.DeptId\n'
        'GROUP BY d.DeptName;',
    blanks: ['LEFT'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'LEFT JOIN from Departments keeps all departments. COUNT(e.EmpId) returns 0 for departments with no matching employees.',
  ),
  Question(
    id: 'joins-004',
    topicId: 'complex-joins',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'A CROSS JOIN between a table of 5 rows and a table of 4 rows produces how many rows?',
    options: ['5', '4', '20', '9'],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'CROSS JOIN returns the Cartesian product — every row from table A paired with every row from table B: 5 × 4 = 20.',
  ),
  Question(
    id: 'joins-005',
    topicId: 'complex-joins',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.buildQuery,
    prompt:
        'Arrange these clauses to find all employees and their department name (keep employees without a department):',
    clauses: [
      'SELECT e.Name, d.DeptName',
      'FROM Employees e',
      'LEFT JOIN Departments d ON e.DeptId = d.DeptId',
      'ORDER BY e.Name;',
    ],
    correctOrder:
        'SELECT e.Name, d.DeptName FROM Employees e LEFT JOIN Departments d ON e.DeptId = d.DeptId ORDER BY e.Name;',
    gradeMethod: GradeMethod.exact,
    explanation:
        'SELECT → FROM → LEFT JOIN → ORDER BY is the correct clause order. LEFT JOIN preserves employees whose DeptId is NULL.',
  ),

  // ── subqueries ───────────────────────────────────────────────────────────
  Question(
    id: 'subq-001',
    topicId: 'subqueries',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'Where can a subquery be placed in a SELECT statement? (Choose the most complete answer.)',
    options: [
      'Only in the WHERE clause',
      'Only in the FROM clause',
      'In the SELECT list, FROM clause, or WHERE clause',
      'Only in the HAVING clause',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Subqueries are valid in SELECT (scalar subquery), FROM (derived table), WHERE/HAVING (filter), and even ORDER BY.',
  ),
  Question(
    id: 'subq-002',
    topicId: 'subqueries',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Fill in the blank to return employees in the Sales department using a subquery:\n\n'
        'SELECT Name FROM Employees\n'
        'WHERE DeptId ____ (\n'
        '  SELECT DeptId FROM Departments WHERE DeptName = \'Sales\'\n'
        ');',
    blanks: ['IN,='],
    gradeMethod: GradeMethod.exact,
    explanation:
        'IN or = both work here: IN handles a multi-row subquery, = works when the subquery is guaranteed to return one row.',
  ),
  Question(
    id: 'subq-003',
    topicId: 'subqueries',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'Which keyword is used to check whether a subquery returns at least one row?',
    options: ['IN', 'EXISTS', 'ANY', 'ALL'],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'EXISTS returns TRUE if the subquery yields any row. It stops scanning as soon as the first match is found, making it efficient.',
  ),
  Question(
    id: 'subq-004',
    topicId: 'subqueries',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.buildQuery,
    prompt: 'Build a query that returns employees who earn more than the average salary:',
    clauses: [
      'SELECT Name, Salary',
      'FROM Employees',
      'WHERE Salary > (SELECT AVG(Salary) FROM Employees);',
    ],
    correctOrder:
        'SELECT Name, Salary FROM Employees WHERE Salary > (SELECT AVG(Salary) FROM Employees);',
    gradeMethod: GradeMethod.exact,
    explanation:
        'The scalar subquery computes the overall average once; the outer query filters employees above that threshold.',
  ),

  // ── group-by-having ──────────────────────────────────────────────────────
  Question(
    id: 'gbhav-001',
    topicId: 'group-by-having',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt: 'What is the key difference between WHERE and HAVING?',
    options: [
      'WHERE filters after grouping; HAVING filters before grouping',
      'WHERE filters rows before grouping; HAVING filters groups after aggregation',
      'They are interchangeable',
      'HAVING can only be used with COUNT()',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'WHERE filters individual rows before any grouping occurs. HAVING filters the resulting groups (after GROUP BY and aggregate functions).',
  ),
  Question(
    id: 'gbhav-002',
    topicId: 'group-by-having',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Complete the query to list departments with more than 2 employees:\n\n'
        'SELECT DeptId, COUNT(*) AS Total\n'
        'FROM Employees\n'
        'GROUP BY DeptId\n'
        '____ COUNT(*) > 2;',
    blanks: ['HAVING'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'HAVING is required to filter on aggregate results like COUNT(*). WHERE cannot reference aggregates.',
  ),
  Question(
    id: 'gbhav-003',
    topicId: 'group-by-having',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'Which of the following will cause a SQL Server error?',
    options: [
      'SELECT DeptId, COUNT(*) FROM Employees GROUP BY DeptId',
      'SELECT DeptId, AVG(Salary) FROM Employees GROUP BY DeptId HAVING AVG(Salary) > 50000',
      'SELECT DeptId, Name FROM Employees GROUP BY DeptId',
      'SELECT COUNT(*) FROM Employees',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Name is not in the GROUP BY clause and is not inside an aggregate function. SQL Server requires every non-aggregate column in SELECT to appear in GROUP BY.',
  ),
  Question(
    id: 'gbhav-004',
    topicId: 'group-by-having',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.buildQuery,
    prompt:
        'Build a query to find the average salary per department, showing only departments whose average exceeds 60000:',
    clauses: [
      'SELECT DeptId, AVG(Salary) AS AvgSal',
      'FROM Employees',
      'GROUP BY DeptId',
      'HAVING AVG(Salary) > 60000;',
    ],
    correctOrder:
        'SELECT DeptId, AVG(Salary) AS AvgSal FROM Employees GROUP BY DeptId HAVING AVG(Salary) > 60000;',
    gradeMethod: GradeMethod.exact,
    explanation:
        'SELECT → FROM → GROUP BY → HAVING is the correct order. HAVING filters groups, not individual rows.',
  ),

  // ── correlated-subqueries ────────────────────────────────────────────────
  Question(
    id: 'corr-001',
    topicId: 'correlated-subqueries',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt: 'What makes a correlated subquery different from a non-correlated subquery?',
    options: [
      'A correlated subquery runs only once',
      'A correlated subquery references a column from the outer query, so it re-runs for each outer row',
      'A correlated subquery cannot use aggregate functions',
      'A correlated subquery always uses EXISTS',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Correlation means the inner query refers to a column from the outer query (e.g. e.DeptId). This causes the subquery to execute once per outer row.',
  ),
  Question(
    id: 'corr-002',
    topicId: 'correlated-subqueries',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'Which query correctly finds employees earning more than their department\'s average salary?',
    options: [
      'SELECT Name FROM Employees WHERE Salary > AVG(Salary)',
      'SELECT Name FROM Employees e WHERE Salary > (SELECT AVG(Salary) FROM Employees e2 WHERE e2.DeptId = e.DeptId)',
      'SELECT Name FROM Employees WHERE Salary > (SELECT AVG(Salary) FROM Employees)',
      'SELECT Name FROM Employees GROUP BY DeptId HAVING Salary > AVG(Salary)',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Option B is a correlated subquery that computes the department average for each employee\'s own department (e2.DeptId = e.DeptId). Option C uses the overall average, not per-department.',
  ),
  Question(
    id: 'corr-003',
    topicId: 'correlated-subqueries',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Complete the correlated subquery using EXISTS:\n\n'
        'SELECT d.DeptName FROM Departments d\n'
        'WHERE ____ (\n'
        '  SELECT 1 FROM Employees e WHERE e.DeptId = d.DeptId\n'
        ');',
    blanks: ['EXISTS'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'EXISTS checks for at least one matching employee row for each department. It returns departments that have at least one employee.',
  ),

  // ── ctes ─────────────────────────────────────────────────────────────────
  Question(
    id: 'cte-001',
    topicId: 'ctes',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt: 'Which keyword introduces a Common Table Expression in T-SQL?',
    options: ['CTE', 'WITH', 'DEFINE', 'DECLARE'],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'CTEs begin with the WITH keyword: WITH cte_name AS (SELECT ...) SELECT ... FROM cte_name.',
  ),
  Question(
    id: 'cte-002',
    topicId: 'ctes',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Fill in the blanks to create a CTE named HighPaid and query it:\n\n'
        '____ HighPaid AS (\n'
        '  SELECT * FROM Employees WHERE Salary > 80000\n'
        ')\n'
        'SELECT Name FROM ____;',
    blanks: ['WITH', 'HighPaid'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'WITH introduces the CTE. The CTE name (HighPaid) is then referenced in the final SELECT just like a table.',
  ),
  Question(
    id: 'cte-003',
    topicId: 'ctes',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt: 'How long does a CTE\'s result set persist?',
    options: [
      'For the current session',
      'For the current database connection',
      'Only for the single statement immediately following the WITH clause',
      'Until explicitly dropped with DROP CTE',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'A CTE is scoped to the single query immediately following the WITH clause. It cannot be reused across multiple queries.',
  ),
  Question(
    id: 'cte-004',
    topicId: 'ctes',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.buildQuery,
    prompt:
        'Build a CTE called DeptStats that calculates the average salary per department, then join it to Employees:',
    clauses: [
      'WITH DeptStats AS (SELECT DeptId, AVG(Salary) AS AvgSal FROM Employees GROUP BY DeptId)',
      'SELECT e.Name, e.Salary, ds.AvgSal',
      'FROM Employees e',
      'JOIN DeptStats ds ON e.DeptId = ds.DeptId;',
    ],
    correctOrder:
        'WITH DeptStats AS (SELECT DeptId, AVG(Salary) AS AvgSal FROM Employees GROUP BY DeptId) SELECT e.Name, e.Salary, ds.AvgSal FROM Employees e JOIN DeptStats ds ON e.DeptId = ds.DeptId;',
    gradeMethod: GradeMethod.exact,
    explanation:
        'The CTE is defined first with WITH, then the main SELECT references it by name as if it were a table.',
  ),

  // ── window-functions ─────────────────────────────────────────────────────
  Question(
    id: 'wf-001',
    topicId: 'window-functions',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt: 'Which clause in a window function defines the subset of rows to operate over?',
    options: ['PARTITION BY', 'GROUP BY', 'ORDER BY', 'FILTER BY'],
    correctOption: 0,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'PARTITION BY inside OVER() divides rows into groups (windows). The function runs independently within each partition.',
  ),
  Question(
    id: 'wf-002',
    topicId: 'window-functions',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'What is the difference between RANK() and DENSE_RANK() when there are ties?',
    options: [
      'They are identical',
      'RANK() skips numbers after a tie; DENSE_RANK() does not skip',
      'DENSE_RANK() skips numbers after a tie; RANK() does not',
      'RANK() cannot handle ties',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'If two rows tie at rank 1, RANK() assigns both rank 1 and skips rank 2 (next rank is 3). DENSE_RANK() assigns both rank 1 and the next is rank 2.',
  ),
  Question(
    id: 'wf-003',
    topicId: 'window-functions',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Complete the window function expression to assign a sequential number to each employee within their department, ordered by salary descending:\n\n'
        'SELECT Name, DeptId,\n'
        '       ROW_NUMBER() ____ (PARTITION BY DeptId ORDER BY Salary DESC) AS RowNum\n'
        'FROM Employees;',
    blanks: ['OVER'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'OVER(...) is mandatory for all window functions — it defines the window. Without OVER, ROW_NUMBER() is not valid syntax.',
  ),
  Question(
    id: 'wf-004',
    topicId: 'window-functions',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'What is wrong with this query?\n\n'
        'SELECT Name, Salary, RANK() OVER (ORDER BY Salary DESC) AS Rnk\n'
        'FROM Employees\n'
        'GROUP BY DeptId;',
    options: [
      'RANK() is not a valid function in SQL Server',
      'ORDER BY is not allowed inside OVER()',
      'Name and Salary are not in GROUP BY and not aggregated — this will error',
      'Nothing is wrong',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'GROUP BY DeptId collapses rows to one per department. Name and Salary are row-level columns not included in GROUP BY, causing an error. Window functions don\'t require GROUP BY.',
  ),
];
