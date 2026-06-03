import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/gamification.dart';
import '../data/models/progress.dart';
import '../data/repositories/progress_repository.dart';

final progressRepositoryProvider =
    Provider<ProgressRepository>((ref) => ProgressRepository());

class ProgressMapNotifier extends AsyncNotifier<Map<String, Progress>> {
  @override
  Future<Map<String, Progress>> build() async {
    return ref.read(progressRepositoryProvider).readAll();
  }

  Future<void> recordAnswer(
    String topicId,
    String questionId,
    bool correct,
    int difficulty,
  ) async {
    final current = state.value ?? {};
    final prev = current[topicId] ?? Progress.empty(topicId);

    final newCompleted = prev.questionsCompleted + 1;
    final newCorrect = prev.correctCount + (correct ? 1 : 0);
    final newAccuracy = newCorrect / newCompleted;
    final newMastered = newCompleted >= kMasteryMinQuestions &&
        newAccuracy >= kMasteryMinAccuracy;

    final newMissedQueue = List<String>.from(prev.missedQueue);
    if (!correct && !newMissedQueue.contains(questionId)) {
      newMissedQueue.add(questionId);
    } else if (correct) {
      newMissedQueue.remove(questionId);
    }

    final updated = prev.copyWith(
      questionsCompleted: newCompleted,
      correctCount: newCorrect,
      accuracy: newAccuracy,
      mastered: newMastered,
      lastAttempt: DateTime.now(),
      missedQueue: newMissedQueue,
    );

    await ref.read(progressRepositoryProvider).save(updated);

    final newMap = Map<String, Progress>.from(current);
    newMap[topicId] = updated;
    state = AsyncData(newMap);
  }

  Future<void> resetTopic(String topicId) async {
    await ref.read(progressRepositoryProvider).delete(topicId);
    final current = Map<String, Progress>.from(state.value ?? {});
    current.remove(topicId);
    state = AsyncData(current);
  }

  Future<void> resetAll() async {
    await ref.read(progressRepositoryProvider).deleteAll();
    state = const AsyncData({});
  }
}

final progressMapProvider =
    AsyncNotifierProvider<ProgressMapNotifier, Map<String, Progress>>(
        ProgressMapNotifier.new);

final topicProgressProvider =
    Provider.family<Progress, String>((ref, topicId) {
  final map = ref.watch(progressMapProvider).value ?? {};
  return map[topicId] ?? Progress.empty(topicId);
});
