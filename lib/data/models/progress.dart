import '../../core/constants/gamification.dart';

class Progress {
  final String topicId;
  final int questionsCompleted;
  final int correctCount;
  final double accuracy;
  final bool mastered;
  final bool completed;
  final DateTime? lastAttempt;
  final List<String> missedQueue;

  const Progress({
    required this.topicId,
    required this.questionsCompleted,
    required this.correctCount,
    required this.accuracy,
    required this.mastered,
    required this.completed,
    this.lastAttempt,
    this.missedQueue = const [],
  });

  factory Progress.empty(String topicId) => Progress(
        topicId: topicId,
        questionsCompleted: 0,
        correctCount: 0,
        accuracy: 0.0,
        mastered: false,
        completed: false,
      );

  bool get isMastered =>
      questionsCompleted >= kMasteryMinQuestions &&
      accuracy >= kMasteryMinAccuracy;

  Progress copyWith({
    int? questionsCompleted,
    int? correctCount,
    double? accuracy,
    bool? mastered,
    bool? completed,
    DateTime? lastAttempt,
    List<String>? missedQueue,
  }) {
    return Progress(
      topicId: topicId,
      questionsCompleted: questionsCompleted ?? this.questionsCompleted,
      correctCount: correctCount ?? this.correctCount,
      accuracy: accuracy ?? this.accuracy,
      mastered: mastered ?? this.mastered,
      completed: completed ?? this.completed,
      lastAttempt: lastAttempt ?? this.lastAttempt,
      missedQueue: missedQueue ?? this.missedQueue,
    );
  }

  Map<String, dynamic> toJson() => {
        'topicId': topicId,
        'questionsCompleted': questionsCompleted,
        'correctCount': correctCount,
        'accuracy': accuracy,
        'mastered': mastered,
        'completed': completed,
        'lastAttempt': lastAttempt?.toIso8601String(),
        'missedQueue': missedQueue,
      };

  factory Progress.fromJson(Map<String, dynamic> json) => Progress(
        topicId: json['topicId'] as String,
        questionsCompleted: json['questionsCompleted'] as int? ?? 0,
        correctCount: json['correctCount'] as int? ?? 0,
        accuracy: (json['accuracy'] as num?)?.toDouble() ?? 0.0,
        mastered: json['mastered'] as bool? ?? false,
        completed: json['completed'] as bool? ?? false,
        lastAttempt: json['lastAttempt'] != null
            ? DateTime.parse(json['lastAttempt'] as String)
            : null,
        missedQueue: (json['missedQueue'] as List<dynamic>?)
                ?.map((e) => e as String)
                .toList() ??
            [],
      );
}
