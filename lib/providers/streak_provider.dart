import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../core/constants/hive_constants.dart';
import '../core/utils/date_utils.dart' as du;

class StreakState {
  final int currentStreak;
  final int longestStreak;
  final DateTime? lastActiveDate;
  final int totalXp;
  final int todayCompleted;

  const StreakState({
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.lastActiveDate,
    this.totalXp = 0,
    this.todayCompleted = 0,
  });

  StreakState copyWith({
    int? currentStreak,
    int? longestStreak,
    DateTime? lastActiveDate,
    int? totalXp,
    int? todayCompleted,
  }) {
    return StreakState(
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      totalXp: totalXp ?? this.totalXp,
      todayCompleted: todayCompleted ?? this.todayCompleted,
    );
  }
}

class StreakNotifier extends Notifier<StreakState> {
  @override
  StreakState build() {
    final box = Hive.box(kBoxSettings);
    final lastStr = box.get(kKeyLastActiveDate) as String?;
    final lastDate = lastStr != null ? DateTime.tryParse(lastStr) : null;
    final today = DateTime.now();

    int todayCompleted = box.get(kKeyTodayCompleted, defaultValue: 0) as int;
    final todayStr = box.get(kKeyTodayDate) as String?;
    if (todayStr == null || !du.isSameDay(DateTime.parse(todayStr), today)) {
      todayCompleted = 0;
    }

    return StreakState(
      currentStreak: box.get(kKeyCurrentStreak, defaultValue: 0) as int,
      longestStreak: box.get(kKeyLongestStreak, defaultValue: 0) as int,
      lastActiveDate: lastDate,
      totalXp: box.get(kKeyTotalXp, defaultValue: 0) as int,
      todayCompleted: todayCompleted,
    );
  }

  void addXp(int xp) {
    final newXp = state.totalXp + xp;
    Hive.box(kBoxSettings).put(kKeyTotalXp, newXp);
    state = state.copyWith(totalXp: newXp);
  }

  void incrementTodayCompleted() {
    final today = DateTime.now();
    final box = Hive.box(kBoxSettings);
    box.put(kKeyTodayDate, du.toDateString(today));
    final newCount = state.todayCompleted + 1;
    box.put(kKeyTodayCompleted, newCount);
    state = state.copyWith(todayCompleted: newCount);
  }

  void recordActivity() {
    final today = DateTime.now();
    final box = Hive.box(kBoxSettings);
    final last = state.lastActiveDate;

    int newStreak;
    if (last == null) {
      newStreak = 1;
    } else if (du.isSameDay(last, today)) {
      return;
    } else if (du.isYesterday(last, today)) {
      newStreak = state.currentStreak + 1;
    } else {
      newStreak = 1;
    }

    final newLongest = max(state.longestStreak, newStreak);
    box.put(kKeyCurrentStreak, newStreak);
    box.put(kKeyLongestStreak, newLongest);
    box.put(kKeyLastActiveDate, today.toIso8601String());

    state = state.copyWith(
      currentStreak: newStreak,
      longestStreak: newLongest,
      lastActiveDate: today,
    );
  }

  void reset() {
    final box = Hive.box(kBoxSettings);
    box.put(kKeyCurrentStreak, 0);
    box.put(kKeyLongestStreak, 0);
    box.put(kKeyTotalXp, 0);
    box.put(kKeyTodayCompleted, 0);
    state = const StreakState();
  }
}

final streakProvider = NotifierProvider<StreakNotifier, StreakState>(StreakNotifier.new);
