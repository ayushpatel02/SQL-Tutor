import '../../models/enums.dart';
import '../../models/question.dart';

const List<Question> advancedTransactionsQuestions = [
  Question(
    id: 'tc-001',
    topicId: 'try-catch',
    tier: Tier.advanced,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'In T-SQL TRY...CATCH, what happens if no error occurs in the TRY block?',
    options: [
      'The CATCH block always executes after TRY',
      'The CATCH block is skipped and execution continues after END CATCH',
      'The statement is rolled back automatically',
      'An exception is raised',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'If the TRY block completes without error, execution jumps past the CATCH block to the statement after END CATCH.',
  ),
  Question(
    id: 'tc-002',
    topicId: 'try-catch',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Complete the error-handling skeleton:\n\n'
        'BEGIN ____\n'
        '  -- risky statement\n'
        'END TRY\n'
        'BEGIN ____\n'
        '  SELECT ERROR_MESSAGE();\n'
        'END CATCH',
    blanks: ['TRY', 'CATCH'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'T-SQL structured error handling uses BEGIN TRY…END TRY followed by BEGIN CATCH…END CATCH. Error details are available via ERROR_NUMBER(), ERROR_MESSAGE(), ERROR_SEVERITY() inside the CATCH block.',
  ),
  Question(
    id: 'tc-003',
    topicId: 'try-catch',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'Which function inside a CATCH block returns the error message text?',
    options: ['@@ERROR', 'ERROR_NUMBER()', 'ERROR_MESSAGE()', 'RAISERROR()'],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'ERROR_MESSAGE() returns the descriptive text of the error. ERROR_NUMBER() returns the error code. @@ERROR (outside CATCH) returns the last error number but resets after every statement.',
  ),
  Question(
    id: 'tc-004',
    topicId: 'try-catch',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.buildQuery,
    prompt:
        'Build a TRY...CATCH block that rolls back a transaction if an error occurs:',
    clauses: [
      'BEGIN TRY',
      'BEGIN TRANSACTION;',
      'INSERT INTO Employees VALUES (99, \'Test\', 1, 50000, \'2024-01-01\', NULL);',
      'COMMIT TRANSACTION;',
      'END TRY',
      'BEGIN CATCH',
      'IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;',
      'SELECT ERROR_MESSAGE() AS ErrorMsg;',
      'END CATCH;',
    ],
    correctOrder:
        'BEGIN TRY BEGIN TRANSACTION; INSERT INTO Employees VALUES (99, \'Test\', 1, 50000, \'2024-01-01\', NULL); COMMIT TRANSACTION; END TRY BEGIN CATCH IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION; SELECT ERROR_MESSAGE() AS ErrorMsg; END CATCH;',
    gradeMethod: GradeMethod.exact,
    explanation:
        'TRY wraps the risky work including transaction control. CATCH rolls back if @@TRANCOUNT > 0 (an open transaction exists) and surfaces the error message.',
  ),
  Question(
    id: 'tc-005',
    topicId: 'try-catch',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'What does the THROW statement (without parameters) do inside a CATCH block?',
    options: [
      'Raises a new generic error',
      'Re-raises the original error that triggered the CATCH block',
      'Silently swallows the error',
      'Commits the current transaction',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'THROW (with no arguments) inside a CATCH block re-raises the original error with its original number, severity, and state — propagating it to the caller. This is preferred over RAISERROR for re-raising.',
  ),
];
