import '../../models/enums.dart';
import '../../models/question.dart';

const List<Question> databaseManagementQuestions = [
  // ── backup-recovery ───────────────────────────────────────────────────────
  Question(
    id: 'bk-001',
    topicId: 'backup-recovery',
    tier: Tier.advanced,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'What is the correct restore order for point-in-time recovery in SQL Server?',
    options: [
      'Transaction log → Full backup → Differential',
      'Full backup → Differential → Transaction log backups (in order)',
      'Differential → Full backup → Transaction log',
      'Any order — SQL Server re-orders automatically',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Always restore: 1) the most recent Full backup WITH NORECOVERY, 2) the most recent Differential WITH NORECOVERY, 3) all subsequent Transaction Log backups in order, final one WITH RECOVERY.',
  ),
  Question(
    id: 'bk-002',
    topicId: 'backup-recovery',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'What is the difference between a Full and a Differential backup?',
    options: [
      'A Full backup captures only changed pages; a Differential captures all pages',
      'A Full backup captures the entire database; a Differential captures only pages changed since the last Full backup',
      'They are identical except for file size',
      'A Differential backup includes transaction logs; a Full backup does not',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'A Full backup copies the entire database. A Differential backup copies only extents (pages) modified since the last Full backup, making it faster to take but still requiring the Full backup for restore.',
  ),
  Question(
    id: 'bk-003',
    topicId: 'backup-recovery',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'To restore a full backup but keep the database in a non-recoverable state so you can apply more backups:\n\n'
        'RESTORE DATABASE MyDB FROM DISK = \'C:\\Backups\\full.bak\'\n'
        'WITH ____;',
    blanks: ['NORECOVERY'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'WITH NORECOVERY leaves the database in a "restoring" state, allowing additional backup files (differential or log) to be applied. The final restore uses WITH RECOVERY to bring the database online.',
  ),

  // ── profiler-extended-events ──────────────────────────────────────────────
  Question(
    id: 'xev-001',
    topicId: 'profiler-extended-events',
    tier: Tier.advanced,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'Why is SQL Server Extended Events preferred over SQL Profiler?',
    options: [
      'Extended Events is easier to configure in SSMS',
      'Extended Events has lower overhead and more flexible targets than Profiler',
      'Profiler cannot capture query text',
      'Profiler is not available in SQL Server 2019+',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Extended Events is designed for minimal performance overhead. It supports multiple targets (ring buffer, file, pair matching) and more event types than Profiler. Profiler is deprecated.',
  ),
  Question(
    id: 'xev-002',
    topicId: 'profiler-extended-events',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'What is the ring_buffer target in Extended Events?',
    options: [
      'A file on disk that stores event data permanently',
      'An in-memory circular buffer that retains the most recent N events',
      'A table in the msdb database',
      'A network endpoint for streaming events',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'The ring_buffer target holds events in memory (circular — oldest are overwritten when full). It\'s great for live diagnosis. For long-term capture, use the event_file target (writes to disk).',
  ),
  Question(
    id: 'xev-003',
    topicId: 'profiler-extended-events',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.fillBlank,
    prompt:
        'Complete the T-SQL to start an Extended Events session:\n\n'
        'ALTER EVENT SESSION MySession ON SERVER STATE = ____;',
    blanks: ['START'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'ALTER EVENT SESSION … STATE = START activates the session. STATE = STOP deactivates it. DROP EVENT SESSION removes it entirely.',
  ),
];
