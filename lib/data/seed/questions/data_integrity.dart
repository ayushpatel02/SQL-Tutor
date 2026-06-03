import '../../models/enums.dart';
import '../../models/question.dart';

const List<Question> dataIntegrityQuestions = [
  Question(
    id: 'fk-001',
    topicId: 'foreign-keys',
    tier: Tier.intermediate,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'A foreign key constraint prevents which of the following?',
    options: [
      'Inserting duplicate primary keys',
      'Inserting a child row whose foreign key value does not exist in the parent table',
      'Updating a primary key column',
      'Selecting from a table without joining',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Foreign keys enforce referential integrity: a child row\'s FK value must exist as a PK in the parent table. Inserting an orphan child row will fail.',
  ),
  Question(
    id: 'fk-002',
    topicId: 'foreign-keys',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'What does ON DELETE CASCADE mean on a foreign key?',
    options: [
      'Deleting a child row also deletes the parent row',
      'Deleting a parent row automatically deletes all matching child rows',
      'Deleting a parent row sets child FK columns to NULL',
      'It prevents deletion of parent rows that have children',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'ON DELETE CASCADE means: when a parent row is deleted, SQL Server automatically deletes all child rows that reference it.',
  ),
  Question(
    id: 'fk-003',
    topicId: 'foreign-keys',
    tier: Tier.intermediate,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'Complete the FK constraint syntax:\n\n'
        'CONSTRAINT fk_emp_dept\n'
        '  ____ KEY (DeptId)\n'
        '  REFERENCES Departments(DeptId);',
    blanks: ['FOREIGN'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'FOREIGN KEY declares the referencing column(s). REFERENCES specifies the parent table and column(s).',
  ),
  Question(
    id: 'fk-004',
    topicId: 'foreign-keys',
    tier: Tier.intermediate,
    difficulty: 3,
    type: QuestionType.mcq,
    prompt:
        'Which action will SQL Server take by default when you try to delete a parent row that has child rows, and no cascade action is defined?',
    options: [
      'Silently delete both parent and child rows',
      'Set child FK columns to NULL',
      'Raise an error and prevent the deletion',
      'Commit the delete and leave orphan child rows',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'Without CASCADE or SET NULL, the default behaviour (NO ACTION / RESTRICT) is to raise an error and reject the delete if child rows exist.',
  ),
];
