import '../models/question.dart';
import 'questions/advanced_queries.dart';
import 'questions/data_integrity.dart';
import 'questions/performance_tuning.dart';
import 'questions/stored_procedures.dart';
import 'questions/transactions.dart';
import 'questions/advanced_data_manipulation.dart';
import 'questions/complex_querying.dart';
import 'questions/advanced_performance.dart';
import 'questions/security.dart';
import 'questions/advanced_transactions.dart';
import 'questions/database_management.dart';

const List<Question> allQuestions = [
  ...advancedQueriesQuestions,
  ...dataIntegrityQuestions,
  ...performanceTuningQuestions,
  ...storedProceduresQuestions,
  ...transactionsQuestions,
  ...advancedDataManipulationQuestions,
  ...complexQueryingQuestions,
  ...advancedPerformanceQuestions,
  ...securityQuestions,
  ...advancedTransactionsQuestions,
  ...databaseManagementQuestions,
];
