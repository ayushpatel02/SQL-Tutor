import '../../models/enums.dart';
import '../../models/question.dart';

const List<Question> securityQuestions = [
  // ── encryption-masking ────────────────────────────────────────────────────
  Question(
    id: 'enc-001',
    topicId: 'encryption-masking',
    tier: Tier.advanced,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'Transparent Data Encryption (TDE) protects data at what level?',
    options: [
      'Column level — individual columns are encrypted',
      'Row level — individual rows are encrypted',
      'File level — the database data and log files are encrypted at rest',
      'Network level — data is encrypted in transit',
    ],
    correctOption: 2,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'TDE encrypts the database files on disk (data files, log files, backups). Data is decrypted automatically when read into memory, so application code requires no changes.',
  ),
  Question(
    id: 'enc-002',
    topicId: 'encryption-masking',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'Dynamic Data Masking (DDM) in SQL Server:',
    options: [
      'Encrypts columns so that even the DBA cannot read values',
      'Obfuscates column values for unprivileged users at query time without changing stored data',
      'Permanently replaces sensitive values with masked versions',
      'Works only on VARCHAR columns',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'DDM presents masked values (e.g. XXXX@XXXX.com) to users without UNMASK permission, while the actual data remains unchanged in storage.',
  ),
  Question(
    id: 'enc-003',
    topicId: 'encryption-masking',
    tier: Tier.advanced,
    difficulty: 3,
    type: QuestionType.fillBlank,
    prompt:
        'Add a partial mask to a credit card column showing only the last 4 digits:\n\n'
        "ALTER TABLE Payments ADD CardNumber NVARCHAR(20) MASKED WITH (FUNCTION = 'partial(0,\"XXXX-XXXX-XXXX-\",4)');",
    blanks: ['partial'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'The partial() masking function: partial(prefix_chars, padding_string, suffix_chars). Here 0 prefix chars, \'XXXX-XXXX-XXXX-\' padding, 4 suffix chars reveals the last 4 digits.',
  ),

  // ── roles-permissions ─────────────────────────────────────────────────────
  Question(
    id: 'perm-001',
    topicId: 'roles-permissions',
    tier: Tier.advanced,
    difficulty: 1,
    type: QuestionType.mcq,
    prompt:
        'Which T-SQL statement grants a user SELECT permission on a table?',
    options: [
      'ALLOW SELECT ON Employees TO alice',
      'GRANT SELECT ON Employees TO alice',
      'PERMIT SELECT ON Employees TO alice',
      'SET SELECT ON Employees FOR alice',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'GRANT permission ON object TO principal is the standard syntax. The inverse operations are DENY (explicitly blocks even if role grants it) and REVOKE (removes a GRANT or DENY).',
  ),
  Question(
    id: 'perm-002',
    topicId: 'roles-permissions',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.mcq,
    prompt:
        'What is the difference between DENY and REVOKE in SQL Server?',
    options: [
      'They are identical',
      'DENY explicitly blocks access even if a role grants it; REVOKE removes a prior GRANT or DENY',
      'REVOKE blocks access; DENY removes it',
      'DENY only works on logins; REVOKE only works on database users',
    ],
    correctOption: 1,
    gradeMethod: GradeMethod.mcq,
    explanation:
        'DENY always wins over GRANT — even if a user\'s role grants SELECT, a DENY on the user prevents access. REVOKE simply removes a previously granted or denied permission.',
  ),
  Question(
    id: 'perm-003',
    topicId: 'roles-permissions',
    tier: Tier.advanced,
    difficulty: 2,
    type: QuestionType.fillBlank,
    prompt:
        'The built-in database role that allows reading all data but no modifications is:\n\n'
        'ALTER ROLE ____ ADD MEMBER alice;',
    blanks: ['db_datareader'],
    gradeMethod: GradeMethod.exact,
    explanation:
        'db_datareader grants SELECT on all user tables and views in the database. db_datawriter grants INSERT/UPDATE/DELETE. db_owner has full control.',
  ),
];
