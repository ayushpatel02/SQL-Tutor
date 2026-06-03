import '../../models/enums.dart';
import '../../models/question.dart';

const List<Question> complexQueryingQuestions = [
  // ── advanced-window-functions ─────────────────────────────────────────────
  Question(
    id: 'awf-001',
    topicId: 'advanced-window-functions',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'Which window function returns the value of a column from the previous row in the window?',
    options: ['LEAD', 'LAG', 'FIRST_VALUE', 'PREV'],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'LAG(column, offset, default) accesses a value from a previous row in the window. LEAD accesses the next row.',
  ),
  Question(
    id: 'awf-002',
    topicId: 'advanced-window-functions',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.fillBlank,
    prompt:
        'Complete the query to show each employee\'s salary and the next-highest salary:\n\n'
        'SELECT Name, Salary,\n'
        '       ____(Salary, 1, NULL) OVER (ORDER BY Salary DESC) AS NextSalary\n'
        'FROM Employees;',
    blanks: ['LEAD'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'LEAD(Salary, 1, NULL) looks one row ahead in the ORDER BY sequence. With ORDER BY Salary DESC, the next row has the next-lower salary.',
  ),
  Question(
    id: 'awf-003',
    topicId: 'advanced-window-functions',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'CUME_DIST() returns a value in which range?',
    options: [
      '0 to 100 (a percentile)',
      '0 exclusive to 1 inclusive (relative rank as a fraction)',
      '-1 to 1',
      'An integer rank',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'CUME_DIST() returns a value > 0 and ≤ 1 representing the proportion of rows that have a value ≤ the current row\'s value.',
  ),

  // ── recursive-ctes ────────────────────────────────────────────────────────
  Question(
    id: 'rcte-001',
    topicId: 'recursive-ctes',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'A recursive CTE consists of two parts joined by which operator?',
    options: ['UNION', 'UNION ALL', 'INTERSECT', 'EXCEPT'],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'The anchor member and recursive member are combined with UNION ALL. UNION would deduplicate, which is rarely correct and slower for hierarchies.',
  ),
  Question(
    id: 'rcte-002',
    topicId: 'recursive-ctes',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'The query hint that limits recursion depth in a recursive CTE is:\n\n'
        'OPTION (____ 50)',
    blanks: ['MAXRECURSION'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'OPTION (MAXRECURSION n) limits the recursive CTE to n iterations (default 100; 0 = unlimited, use carefully). Prevents infinite loops in circular data.',
  ),
  Question(
    id: 'rcte-003',
    topicId: 'recursive-ctes',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'In a recursive CTE for an employee hierarchy, the anchor member typically selects:',
    options: [
      'All employees ordered by salary',
      'Employees whose ManagerId IS NULL (top-level / root nodes)',
      'Employees in the lowest salary bracket',
      'All leaf nodes (employees who manage nobody)',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'The anchor (base case) seeds the recursion with the root nodes — employees who have no manager (ManagerId IS NULL). The recursive member then joins their direct reports.',
  ),

  // ── pivot-unpivot ─────────────────────────────────────────────────────────
  Question(
    id: 'pivot-001',
    topicId: 'pivot-unpivot',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'PIVOT in SQL Server rotates data by:',
    options: [
      'Turning columns into rows',
      'Turning row values into column headings with aggregated data',
      'Transposing all columns and rows',
      'Sorting rows into groups',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'PIVOT takes distinct values from one column and makes them column headings, applying an aggregate (SUM, COUNT, AVG) for each. UNPIVOT reverses this.',
  ),
  Question(
    id: 'pivot-002',
    topicId: 'pivot-unpivot',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'What is the limitation of static PIVOT in SQL Server?',
    options: [
      'PIVOT cannot use COUNT()',
      'The pivot column values must be hard-coded — they do not adapt if new values are added',
      'PIVOT requires a clustered index',
      'PIVOT only works on integer columns',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Static PIVOT requires listing every column value explicitly (e.g. IN ([1],[2],[3])). Dynamic PIVOT uses dynamic SQL to build the column list at runtime from actual data values.',
  ),
];
