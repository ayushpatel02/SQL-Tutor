import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/models/topic.dart';
import '../../../../providers/progress_provider.dart';
import '../../../../providers/question_provider.dart';

class QuizTopicTile extends ConsumerWidget {
  final Topic topic;
  const QuizTopicTile({super.key, required this.topic});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(topicProgressProvider(topic.id));
    final questions = ref.watch(questionsForTopicProvider(topic.id));
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    final total = questions.length;
    final done = progress.questionsCompleted.clamp(0, total);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: total > 0
            ? () => context.push('/quiz/session/${topic.id}')
            : null,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(topic.title,
                        style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(topic.category,
                        style: tt.bodySmall?.copyWith(color: cs.outline)),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: total > 0 ? done / total : 0,
                        minHeight: 6,
                        backgroundColor: cs.outlineVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          '$done/$total questions',
                          style: tt.bodySmall?.copyWith(color: cs.outline),
                        ),
                        if (progress.questionsCompleted > 0) ...[
                          const SizedBox(width: 8),
                          Text(
                            '${(progress.accuracy * 100).round()}% accuracy',
                            style: tt.bodySmall?.copyWith(
                              color: progress.accuracy >= 0.8
                                  ? AppColors.correct
                                  : cs.outline,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (progress.mastered)
                const Icon(Icons.verified_rounded, color: AppColors.masteryGold)
              else
                Icon(Icons.chevron_right, color: cs.outline),
            ],
          ),
        ),
      ),
    );
  }
}
