import '../../models/enums.dart';
import '../../models/question.dart';

const List<Question> storedProceduresQuestions = [
  // ── stored-procedures ─────────────────────────────────────────────────────
  Question(
    id: 'sp-001',
    topicId: 'stored-procedures',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'Which T-SQL statement is used to execute a stored procedure?',
    options: ['RUN', 'CALL', 'EXEC', 'START'],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'EXEC (or EXECUTE) runs a stored procedure. CALL is used in MySQL, not SQL Server.',
  ),
  Question(
    id: 'sp-002',
    topicId: 'stored-procedures',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Fill in the blanks to create a procedure that accepts a DeptId and returns employees:\n\n'
        'CREATE ____ GetEmpsByDept\n'
        '  @DeptId INT\n'
        'AS\n'
        'BEGIN\n'
        '  SELECT Name FROM Employees WHERE DeptId = @DeptId;\n'
        'END;',
    blanks: ['PROCEDURE'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'CREATE PROCEDURE (or PROC) is the correct DDL. Parameters are prefixed with @.',
  ),
  Question(
    id: 'sp-003',
    topicId: 'stored-procedures',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'What does SET NOCOUNT ON do inside a stored procedure?',
    options: [
      'Prevents the procedure from returning any result sets',
      'Suppresses the "N rows affected" message, reducing network traffic',
      'Prevents the procedure from modifying data',
      'Sets the row count limit to zero',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'SET NOCOUNT ON stops the "N row(s) affected" message from being sent to the client after each statement, reducing network overhead without affecting results.',
  ),
  Question(
    id: 'sp-004',
    topicId: 'stored-procedures',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.buildQuery,
    prompt:
        'Build a stored procedure that takes an employee ID and updates their salary by a given percentage:',
    clauses: [
      'CREATE PROCEDURE RaiseSalary @EmpId INT, @PctIncrease DECIMAL(5,2)',
      'AS BEGIN',
      'SET NOCOUNT ON;',
      'UPDATE Employees SET Salary = Salary * (1 + @PctIncrease / 100) WHERE EmpId = @EmpId;',
      'END;',
    ],
    correctOrder:
        'CREATE PROCEDURE RaiseSalary @EmpId INT, @PctIncrease DECIMAL(5,2) AS BEGIN SET NOCOUNT ON; UPDATE Employees SET Salary = Salary * (1 + @PctIncrease / 100) WHERE EmpId = @EmpId; END;',
    gradeMethod: GradeMethod.exact,
    explanation:
        'The procedure signature goes first (CREATE PROCEDURE + parameters), then AS BEGIN…END wraps the body. SET NOCOUNT ON is best placed at the top of the body.',
  ),

  // ── user-defined-functions ────────────────────────────────────────────────
  Question(
    id: 'udf-001',
    topicId: 'user-defined-functions',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'Which type of UDF returns a single value rather than a table?',
    options: [
      'Inline table-valued function',
      'Multi-statement table-valued function',
      'Scalar function',
      'Aggregate function',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'A scalar UDF returns a single value (INT, VARCHAR, etc.). Table-valued functions return result sets.',
  ),
  Question(
    id: 'udf-002',
    topicId: 'user-defined-functions',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Complete the scalar UDF that doubles a number:\n\n'
        'CREATE FUNCTION dbo.Double (@n INT)\n'
        '____ INT\n'
        'AS BEGIN\n'
        '  RETURN @n * 2;\n'
        'END;',
    blanks: ['RETURNS'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'RETURNS specifies the data type returned by a scalar function. It comes after the parameter list and before AS BEGIN.',
  ),
  Question(
    id: 'udf-003',
    topicId: 'user-defined-functions',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'Why should scalar UDFs be avoided in WHERE clauses on large tables?',
    options: [
      'They are not allowed in WHERE clauses',
      'They execute once per row, serializing the query and preventing parallel execution',
      'They cannot access table data',
      'SQL Server ignores scalar UDFs in WHERE clauses',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Scalar UDFs in WHERE clauses are called once per row. This prevents index seeks, inhibits parallelism, and causes performance issues on large tables. Inline TVFs or rewriting logic inline are preferred.',
  ),
];
