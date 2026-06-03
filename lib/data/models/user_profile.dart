import 'enums.dart';

class UserProfile {
  final String name;
  final ExperienceLevel experienceLevel;
  final String goal;
  final int dailyGoalQuestions;
  final DateTime createdAt;

  const UserProfile({
    required this.name,
    required this.experienceLevel,
    required this.goal,
    required this.dailyGoalQuestions,
    required this.createdAt,
  });

  UserProfile copyWith({
    String? name,
    ExperienceLevel? experienceLevel,
    String? goal,
    int? dailyGoalQuestions,
  }) {
    return UserProfile(
      name: name ?? this.name,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      goal: goal ?? this.goal,
      dailyGoalQuestions: dailyGoalQuestions ?? this.dailyGoalQuestions,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'experienceLevel': experienceLevel.name,
        'goal': goal,
        'dailyGoalQuestions': dailyGoalQuestions,
        'createdAt': createdAt.toIso8601String(),
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        name: json['name'] as String,
        experienceLevel: ExperienceLevel.values.firstWhere(
          (e) => e.name == json['experienceLevel'],
          orElse: () => ExperienceLevel.beginner,
        ),
        goal: json['goal'] as String,
        dailyGoalQuestions: json['dailyGoalQuestions'] as int? ?? 10,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}
