import 'enums.dart';

class CodeExample {
  final String caption;
  final String code;

  const CodeExample({required this.caption, required this.code});
}

class Topic {
  final String id;
  final Tier tier;
  final String category;
  final String title;
  final String summary;
  final List<String> referenceUrls;
  final int order;
  final List<CodeExample> examples;

  const Topic({
    required this.id,
    required this.tier,
    required this.category,
    required this.title,
    required this.summary,
    required this.referenceUrls,
    required this.order,
    this.examples = const [],
  });
}
