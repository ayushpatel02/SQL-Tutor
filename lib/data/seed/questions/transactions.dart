import '../../models/enums.dart';
import '../../models/question.dart';

const List<Question> transactionsQuestions = [
  // ── transaction-management ────────────────────────────────────────────────
  Question(
    id: 'tx-001',
    topicId: 'transaction-management',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'Which acronym describes the four key properties of a database transaction?',
    options: ['BASE', 'ACID', 'CRUD', 'MVCC'],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'ACID stands for Atomicity, Consistency, Isolation, and Durability — the four guarantees a transaction must provide.',
  ),
  Question(
    id: 'tx-002',
    topicId: 'transaction-management',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Complete the transaction block:\n\n'
        '____ TRANSACTION;\n'
        '  UPDATE Employees SET Salary = 90000 WHERE EmpId = 1;\n'
        '____ TRANSACTION;',
    blanks: ['BEGIN', 'COMMIT'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'BEGIN TRANSACTION starts the transaction. COMMIT TRANSACTION makes the changes permanent. ROLLBACK TRANSACTION would undo them.',
  ),
  Question(
    id: 'tx-003',
    topicId: 'transaction-management',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'What does @@TRANCOUNT represent?',
    options: [
      'The number of rows affected by the last statement',
      'The number of currently active (nested) transactions in the session',
      'The transaction isolation level',
      'The number of committed transactions since SQL Server started',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        '@@TRANCOUNT returns the nesting level of open transactions. Each BEGIN TRANSACTION increments it; each COMMIT decrements it. ROLLBACK resets it to 0.',
  ),
  Question(
    id: 'tx-004',
    topicId: 'transaction-management',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.buildQuery,
    prompt:
        'Arrange these clauses to write a safe transaction with error handling:',
    clauses: [
      'BEGIN TRANSACTION;',
      'UPDATE Employees SET DeptId = 3 WHERE EmpId = 5;',
      'IF @@ERROR <> 0 ROLLBACK TRANSACTION;',
      'ELSE COMMIT TRANSACTION;',
    ],
    correctOrder:
        'BEGIN TRANSACTION; UPDATE Employees SET DeptId = 3 WHERE EmpId = 5; IF @@ERROR <> 0 ROLLBACK TRANSACTION; ELSE COMMIT TRANSACTION;',
    gradeMethod: GradeMethod.exact,
    explanation:
        'The transaction must start before the DML, then check @@ERROR after. If an error occurred, ROLLBACK; otherwise COMMIT.',
  ),

  // ── isolation-levels ─────────────────────────────────────────────────────
  Question(
    id: 'iso-001',
    topicId: 'isolation-levels',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'What is the default transaction isolation level in SQL Server?',
    options: [
      'READ UNCOMMITTED',
      'READ COMMITTED',
      'REPEATABLE READ',
      'SERIALIZABLE',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'READ COMMITTED is the default. It prevents dirty reads but allows non-repeatable reads and phantom reads.',
  ),
  Question(
    id: 'iso-002',
    topicId: 'isolation-levels',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'Which isolation level allows dirty reads (reading uncommitted changes from another transaction)?',
    options: [
      'READ COMMITTED',
      'REPEATABLE READ',
      'READ UNCOMMITTED',
      'SNAPSHOT',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'READ UNCOMMITTED (or the WITH (NOLOCK) hint) allows dirty reads — you may see data that another transaction later rolls back.',
  ),
  Question(
    id: 'iso-003',
    topicId: 'isolation-levels',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'SNAPSHOT isolation prevents blocking by using which mechanism?',
    options: [
      'Shared locks held for the duration of the transaction',
      'Row versioning stored in tempdb — readers see a consistent snapshot without blocking writers',
      'Serializing all transactions',
      'Exclusive locks on every read',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'SNAPSHOT isolation uses row versioning in tempdb. Each reader sees a consistent point-in-time snapshot. Readers do not block writers and vice versa, at the cost of tempdb space.',
  ),

  // ── locks-deadlocks ───────────────────────────────────────────────────────
  Question(
    id: 'lock-001',
    topicId: 'locks-deadlocks',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'In SQL Server locking, which lock mode is acquired when reading data under READ COMMITTED?',
    options: [
      'Exclusive (X)',
      'Shared (S)',
      'Update (U)',
      'Schema stability (Sch-S)',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Shared (S) locks are taken during reads under READ COMMITTED. They are released as soon as the read is done (not held to end of transaction, unlike REPEATABLE READ).',
  ),
  Question(
    id: 'lock-002',
    topicId: 'locks-deadlocks',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'A deadlock occurs when:',
    options: [
      'A single query takes too long to execute',
      'Two transactions each hold a resource the other needs, creating a circular wait',
      'Too many connections are open at once',
      'An index is missing on a large table',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Deadlock: Transaction A holds lock on resource 1 and needs resource 2; Transaction B holds resource 2 and needs resource 1. Neither can proceed. SQL Server kills one victim.',
  ),
  Question(
    id: 'lock-003',
    topicId: 'locks-deadlocks',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'The WITH (____)  table hint reads data without acquiring shared locks (allows dirty reads):',
    blanks: ['NOLOCK'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'WITH (NOLOCK) is equivalent to READ UNCOMMITTED for that table. Use with caution — you may read uncommitted or inconsistent data.',
  ),
];
