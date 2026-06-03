import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/question.dart';
import '../data/seed/question_bank.dart';

final allQuestionsProvider = Provider<List<Question>>((ref) => allQuestions);

final questionsForTopicProvider =
    Provider.family<List<Question>, String>((ref, topicId) {
  return ref
      .watch(allQuestionsProvider)
      .where((q) => q.topicId == topicId)
      .toList()
    ..sort((a, b) => a.difficulty.compareTo(b.difficulty));
});

// ── Quiz Session ─────────────────────────────────────────────────────────────

class QuizSessionState {
  final List<Question> questions;
  final int currentIndex;
  final Map<String, bool> answers;
  final bool sessionComplete;
  final bool? lastAnswerCorrect;

  const QuizSessionState({
    required this.questions,
    this.currentIndex = 0,
    this.answers = const {},
    this.sessionComplete = false,
    this.lastAnswerCorrect,
  });

  Question? get currentQuestion =>
      currentIndex < questions.length ? questions[currentIndex] : null;

  int get correctCount => answers.values.where((v) => v).length;
  double get accuracy =>
      answers.isEmpty ? 0.0 : correctCount / answers.length;

  QuizSessionState copyWith({
    int? currentIndex,
    Map<String, bool>? answers,
    bool? sessionComplete,
    bool? lastAnswerCorrect,
  }) {
    return QuizSessionState(
      questions: questions,
      currentIndex: currentIndex ?? this.currentIndex,
      answers: answers ?? this.answers,
      sessionComplete: sessionComplete ?? this.sessionComplete,
      lastAnswerCorrect: lastAnswerCorrect,
    );
  }
}

class QuizSessionNotifier extends StateNotifier<QuizSessionState> {
  QuizSessionNotifier(List<Question> questions)
      : super(QuizSessionState(questions: questions));

  void answerQuestion(String questionId, bool correct) {
    final newAnswers = Map<String, bool>.from(state.answers);
    newAnswers[questionId] = correct;
    state = state.copyWith(answers: newAnswers, lastAnswerCorrect: correct);
  }

  void nextQuestion() {
    final next = state.currentIndex + 1;
    if (next >= state.questions.length) {
      state = state.copyWith(sessionComplete: true);
    } else {
      state = state.copyWith(currentIndex: next, lastAnswerCorrect: null);
    }
  }
}

final quizSessionProvider = StateNotifierProvider.autoDispose
    .family<QuizSessionNotifier, QuizSessionState, List<Question>>(
  (ref, questions) => QuizSessionNotifier(questions),
);
