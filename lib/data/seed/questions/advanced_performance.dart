import '../../models/enums.dart';
import '../../models/question.dart';

const List<Question> advancedPerformanceQuestions = [
  // ── advanced-indexing ─────────────────────────────────────────────────────
  Question(
    id: 'aidx-001',
    topicId: 'advanced-indexing',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'A filtered index improves performance when:',
    options: [
      'You need to index every row in the table',
      'Your queries consistently filter on a specific subset of rows (e.g. WHERE Status = \'Active\')',
      'The table has fewer than 1000 rows',
      'You want to replace the clustered index',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'A filtered index only indexes rows matching its WHERE predicate. It is smaller and cheaper to maintain than a full index, and provides fast seeks for queries using the same predicate.',
  ),
  Question(
    id: 'aidx-002',
    topicId: 'advanced-indexing',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'What is a columnstore index best suited for?',
    options: [
      'OLTP workloads with many small point lookups',
      'Large analytical queries (data warehousing / aggregations over many rows)',
      'Unique constraint enforcement',
      'Foreign key lookups',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Columnstore indexes store data column-by-column and use batch-mode processing. They are ideal for analytical queries scanning millions of rows, not for row-by-row OLTP operations.',
  ),
  Question(
    id: 'aidx-003',
    topicId: 'advanced-indexing',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'When should you use REBUILD rather than REORGANIZE for index maintenance?',
    options: [
      'When fragmentation is below 10%',
      'When fragmentation is moderate (10–30%), to avoid locking',
      'When fragmentation exceeds ~30%, REBUILD fully reconstructs the index for better results',
      'REBUILD and REORGANIZE are equivalent',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Common guidance: < 10% — no action; 10–30% — REORGANIZE (online, low impact); > 30% — REBUILD (more thorough, can update statistics). REBUILD takes a brief lock by default unless ALTER INDEX ... REBUILD WITH (ONLINE = ON).',
  ),

  // ── batch-processing ─────────────────────────────────────────────────────
  Question(
    id: 'batch-001',
    topicId: 'batch-processing',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'Why is it better to delete millions of rows in small batches rather than a single DELETE?',
    options: [
      'SQL Server cannot delete more than 1000 rows at once',
      'Small batches keep transactions short, reduce log growth, and release locks sooner to allow other queries',
      'Batches use less CPU',
      'Single DELETE statements are not allowed in SQL Server',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'A single DELETE on millions of rows holds locks and fills the transaction log for the entire operation. Batching commits each chunk, releasing locks early and keeping log growth manageable.',
  ),
  Question(
    id: 'batch-002',
    topicId: 'batch-processing',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'In a batch-delete loop, the condition to stop iterating when no rows were deleted is:\n\n'
        'WHILE ____ > 0',
    blanks: ['@@ROWCOUNT'],
    gradeMethod: GradeMethod.exact,
    explanation:
        '@@ROWCOUNT holds the number of rows affected by the last statement. When it reaches 0, no rows matched the WHERE clause and the loop should exit.',
  ),

  // ── partitioning ──────────────────────────────────────────────────────────
  Question(
    id: 'part-001',
    topicId: 'partitioning',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'What are the two objects required before you can partition a table in SQL Server?',
    options: [
      'A partition index and a partition column',
      'A partition function and a partition scheme',
      'A filegroup and a partition constraint',
      'A partition view and a partition key',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'A partition function defines the boundary values (how rows are divided). A partition scheme maps each partition to a filegroup. The table is then created ON the scheme.',
  ),
  Question(
    id: 'part-002',
    topicId: 'partitioning',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'Partition elimination occurs when:',
    options: [
      'All partitions are queried in parallel',
      'The query optimizer skips partitions whose ranges cannot satisfy the WHERE predicate',
      'The partition column is included in a covering index',
      'A partition is moved to archival storage',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Partition elimination is the key performance benefit: the query plan only accesses partitions relevant to the WHERE clause, avoiding full-table scans on large historical data.',
  ),

  // ── execution-plans-deep ──────────────────────────────────────────────────
  Question(
    id: 'epd-001',
    topicId: 'execution-plans-deep',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'What does a thick arrow between operators in a graphical execution plan indicate?',
    options: [
      'The operator is running in parallel',
      'A large number of rows is flowing between those operators',
      'The operator uses an index',
      'The operator has an estimated cost of 100%',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Arrow thickness in a graphical plan represents estimated (or actual) row count flowing between operators. Thick arrows highlight where the most data is moving — a good starting point for optimization.',
  ),
  Question(
    id: 'epd-002',
    topicId: 'execution-plans-deep',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'A Key Lookup in an execution plan typically means:',
    options: [
      'The query is joining two tables using their primary keys',
      'SQL Server is using a non-clustered index but must look up the clustered index for additional columns not in the NC index',
      'The index is fragmented',
      'The query is doing a full table scan',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'A Key Lookup (or RID Lookup) happens when the non-clustered index satisfies the WHERE clause but not all SELECTed columns — SQL Server must go back to the clustered index. Adding INCLUDE columns to the NC index eliminates this.',
  ),
];
