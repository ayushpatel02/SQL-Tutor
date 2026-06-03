import '../../models/enums.dart';
import '../../models/question.dart';

const List<Question> advancedDataManipulationQuestions = [
  // ── merge-statements ──────────────────────────────────────────────────────
  Question(
    id: 'merge-001',
    topicId: 'merge-statements',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'The MERGE statement combines which three DML operations?',
    options: [
      'SELECT, INSERT, DELETE',
      'INSERT, UPDATE, DELETE',
      'UPDATE, SELECT, TRUNCATE',
      'INSERT, UPDATE, TRUNCATE',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'MERGE can INSERT (new rows), UPDATE (matched rows), and DELETE (rows in target not in source) — all in one atomic statement.',
  ),
  Question(
    id: 'merge-002',
    topicId: 'merge-statements',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Complete the MERGE skeleton:\n\n'
        'MERGE Employees AS target\n'
        'USING Staging AS source\n'
        '  ON target.EmpId = source.EmpId\n'
        'WHEN ____ THEN\n'
        '  UPDATE SET target.Salary = source.Salary\n'
        'WHEN NOT MATCHED BY TARGET THEN\n'
        '  INSERT (EmpId, Name) VALUES (source.EmpId, source.Name);',
    blanks: ['MATCHED'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'WHEN MATCHED handles rows that exist in both source and target. WHEN NOT MATCHED BY TARGET handles new rows in source.',
  ),
  Question(
    id: 'merge-003',
    topicId: 'merge-statements',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'What does WHEN NOT MATCHED BY SOURCE do in a MERGE statement?',
    options: [
      'Inserts rows that are in the source but not the target',
      'Updates rows that differ between source and target',
      'Deletes rows from the target that have no corresponding row in the source',
      'Skips unmatched rows silently',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'WHEN NOT MATCHED BY SOURCE targets rows in the target table that no longer exist in the source — typically used to delete them, completing a full synchronisation.',
  ),

  // ── bulk-operations ───────────────────────────────────────────────────────
  Question(
    id: 'bulk-001',
    topicId: 'bulk-operations',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'Which T-SQL statement imports data from a flat file directly into a SQL Server table?',
    options: ['IMPORT DATA', 'BULK INSERT', 'LOAD FILE', 'INSERT FROM FILE'],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'BULK INSERT is the T-SQL statement for loading data from a file. bcp is the command-line equivalent.',
  ),
  Question(
    id: 'bulk-002',
    topicId: 'bulk-operations',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'In a BULK INSERT statement, what does the TABLOCK hint do?',
    options: [
      'Prevents all reads to the table during load',
      'Takes a table-level lock, enabling minimal logging and faster bulk load',
      'Rolls back the load if any row fails',
      'Forces row-by-row validation',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'TABLOCK acquires a bulk update lock on the entire table. Combined with the right recovery model, this enables minimal logging, making the load much faster.',
  ),
  Question(
    id: 'bulk-003',
    topicId: 'bulk-operations',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'In the BULK INSERT WITH clause, the option that specifies the column delimiter is:\n\n'
        'FIELDTERMINATOR = ____',
    blanks: ["','"],
    gradeMethod: GradeMethod.exact,
    explanation:
        'FIELDTERMINATOR specifies the character separating columns in each row. For CSV files this is a comma. ROWTERMINATOR specifies the row delimiter.',
  ),
];
