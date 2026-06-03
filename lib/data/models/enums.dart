enum ExperienceLevel { beginner, intermediate, advanced }

enum Tier { intermediate, advanced }

enum QuestionType { mcq, fillBlank, buildQuery }

enum GradeMethod { mcq, exact }

extension ExperienceLevelX on ExperienceLevel {
  String get label {
    switch (this) {
      case ExperienceLevel.beginner:
        return 'Beginner';
      case ExperienceLevel.intermediate:
        return 'Intermediate';
      case ExperienceLevel.advanced:
        return 'Advanced';
    }
  }

  String get description {
    switch (this) {
      case ExperienceLevel.beginner:
        return 'I know basic SELECT, WHERE, and JOINs';
      case ExperienceLevel.intermediate:
        return 'I use subqueries, CTEs, and stored procedures';
      case ExperienceLevel.advanced:
        return 'I tune queries, manage indexes, and write complex T-SQL';
    }
  }
}

extension TierX on Tier {
  String get label {
    switch (this) {
      case Tier.intermediate:
        return 'Intermediate';
      case Tier.advanced:
        return 'Advanced';
    }
  }
}
