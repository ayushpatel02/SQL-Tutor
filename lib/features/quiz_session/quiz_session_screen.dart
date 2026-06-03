import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/gamification.dart';
import '../../data/models/enums.dart';
import '../../data/models/question.dart';
import '../../data/seed/curriculum.dart';
import '../../providers/progress_provider.dart';
import '../../providers/question_provider.dart';
import '../../providers/streak_provider.dart';
import '../../router.dart';
import 'widgets/build_query_widget.dart';
import 'widgets/explanation_card.dart';
import 'widgets/fill_blank_widget.dart';
import 'widgets/mcq_widget.dart';

class QuizSessionScreen extends ConsumerStatefulWidget {
  final String topicId;
  const QuizSessionScreen({super.key, required this.topicId});

  @override
  ConsumerState<QuizSessionScreen> createState() => _QuizSessionScreenState();
}

class _QuizSessionScreenState extends ConsumerState<QuizSessionScreen> {
  late List<Question> _questions;
  bool? _lastAnswerCorrect;
  bool _showExplanation = false;

  @override
  void initState() {
    super.initState();
    final all = ref.read(questionsForTopicProvider(widget.topicId));
    _questions = List.from(all)..shuffle();
    if (_questions.length > 10) _questions = _questions.take(10).toList();
  }

  void _onAnswer(QuizSessionNotifier notifier, Question q, bool correct) {
    notifier.answerQuestion(q.id, correct);
    ref.read(progressMapProvider.notifier).recordAnswer(
          widget.topicId,
          q.id,
          correct,
          q.difficulty,
        );
    final xp = calculateXp(q.difficulty);
    ref.read(streakProvider.notifier).addXp(correct ? xp : 0);
    ref.read(streakProvider.notifier).incrementTodayCompleted();

    setState(() {
      _lastAnswerCorrect = correct;
      _showExplanation = true;
    });
  }

  void _next(QuizSessionNotifier notifier, QuizSessionState session) {
    if (session.sessionComplete || session.currentIndex + 1 >= _questions.length) {
      notifier.nextQuestion();
      ref.read(streakProvider.notifier).recordActivity();
      context.go(
        '/results',
        extra: QuizResultsArgs(
          topicId: widget.topicId,
          correct: session.correctCount + (_lastAnswerCorrect == true ? 0 : 0),
          total: _questions.length,
          xpEarned: session.answers.entries
              .where((e) => e.value)
              .fold(0, (sum, e) {
            final q = _questions.firstWhere((q) => q.id == e.key,
                orElse: () => _questions.first);
            return sum + calculateXp(q.difficulty);
          }),
        ),
      );
    } else {
      notifier.nextQuestion();
      setState(() {
        _lastAnswerCorrect = null;
        _showExplanation = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Practice')),
        body: const Center(
          child: Text('No questions available for this topic yet.'),
        ),
      );
    }

    final session = ref.watch(quizSessionProvider(_questions));
    final notifier = ref.read(quizSessionProvider(_questions).notifier);

    final topic = allTopics.firstWhere((t) => t.id == widget.topicId,
        orElse: () => allTopics.first);

    if (session.sessionComplete) {
      // Navigate handled in _next; this is a safety fallback
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.go(
            '/results',
            extra: QuizResultsArgs(
              topicId: widget.topicId,
              correct: session.correctCount,
              total: _questions.length,
              xpEarned: session.answers.entries
                  .where((e) => e.value)
                  .fold(0, (sum, e) {
                final q = _questions.firstWhere((q) => q.id == e.key,
                    orElse: () => _questions.first);
                return sum + calculateXp(q.difficulty);
              }),
            ),
          );
        }
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final q = session.currentQuestion;
    if (q == null) return const SizedBox.shrink();

    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final progress = (session.currentIndex + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(topic.title, overflow: TextOverflow.ellipsis),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(value: progress, minHeight: 4),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress label
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${session.currentIndex + 1} of ${_questions.length}',
                    style: tt.bodySmall?.copyWith(color: cs.outline),
                  ),
                  _DifficultyBadge(difficulty: q.difficulty),
                ],
              ),
              const SizedBox(height: 16),

              // Prompt
              Text(
                q.prompt,
                style: q.prompt.contains('\n')
                    ? GoogleFonts.jetBrainsMono(fontSize: 13, height: 1.6)
                    : tt.bodyLarge?.copyWith(height: 1.5),
              ),
              const SizedBox(height: 24),

              // Question widget (keyed so it rebuilds on question change)
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: KeyedSubtree(
                  key: ValueKey(q.id),
                  child: _buildQuestionWidget(q, session, notifier),
                ),
              ),

              // Explanation
              if (_showExplanation && _lastAnswerCorrect != null)
                ExplanationCard(
                  correct: _lastAnswerCorrect!,
                  explanation: q.explanation,
                ),

              // Next button
              if (_showExplanation) ...[
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => _next(notifier, session),
                  child: Text(
                    session.currentIndex + 1 >= _questions.length
                        ? 'See Results'
                        : 'Next Question',
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionWidget(
    Question q,
    QuizSessionState session,
    QuizSessionNotifier notifier,
  ) {
    final answered = session.answers.containsKey(q.id);
    if (answered) return const SizedBox.shrink();

    switch (q.type) {
      case QuestionType.mcq:
        return McqWidget(
          question: q,
          onAnswer: (correct) => _onAnswer(notifier, q, correct),
        );
      case QuestionType.fillBlank:
        return FillBlankWidget(
          question: q,
          onAnswer: (correct) => _onAnswer(notifier, q, correct),
        );
      case QuestionType.buildQuery:
        return BuildQueryWidget(
          question: q,
          onAnswer: (correct) => _onAnswer(notifier, q, correct),
        );
    }
  }
}

class _DifficultyBadge extends StatelessWidget {
  final int difficulty;
  const _DifficultyBadge({required this.difficulty});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      children: List.generate(3, (i) {
        return Icon(
          Icons.circle,
          size: 8,
          color: i < difficulty ? cs.primary : cs.outlineVariant,
        );
      }),
    );
  }
}
