import 'enums.dart';

class Question {
  final String id;
  final String topicId;
  final Tier tier;
  final int difficulty;
  final QuestionType type;
  final String prompt;
  final List<String> options;
  final int? correctOption;
  final List<String> blanks;
  final List<String> clauses;
  final String correctOrder;
  final GradeMethod gradeMethod;
  final String explanation;
  final bool validated;

  const Question({
    required this.id,
    required this.topicId,
    required this.tier,
    required this.difficulty,
    required this.type,
    required this.prompt,
    this.options = const [],
    this.correctOption,
    this.blanks = const [],
    this.clauses = const [],
    this.correctOrder = '',
    required this.gradeMethod,
    required this.explanation,
    this.validated = true,
  });
}
