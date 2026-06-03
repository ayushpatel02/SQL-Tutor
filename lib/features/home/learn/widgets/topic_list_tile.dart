import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/models/enums.dart';
import '../../../../data/models/progress.dart';
import '../../../../data/models/topic.dart';
import '../../../../providers/progress_provider.dart';
import 'progress_ring.dart';

class TopicListTile extends ConsumerWidget {
  final Topic topic;
  const TopicListTile({super.key, required this.topic});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(topicProgressProvider(topic.id));
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.push('/topic/${topic.id}'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              ProgressRing(
                progress: progress.accuracy.clamp(0.0, 1.0),
                mastered: progress.mastered,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(topic.title, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        _TierChip(tier: topic.tier),
                        const SizedBox(width: 6),
                        Text(topic.category, style: tt.bodySmall?.copyWith(color: cs.outline)),
                      ],
                    ),
                    if (progress.questionsCompleted > 0) ...[
                      const SizedBox(height: 4),
                      Text(
                        '${progress.questionsCompleted} answered · ${(progress.accuracy * 100).round()}% correct',
                        style: tt.bodySmall?.copyWith(color: cs.outline),
                      ),
                    ],
                  ],
                ),
              ),
              if (progress.mastered)
                const Padding(
                  padding: EdgeInsets.only(right: 4),
                  child: Icon(Icons.verified_rounded, color: AppColors.masteryGold, size: 20),
                ),
              if (progress.questionsCompleted > 0)
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, size: 20),
                  onSelected: (v) {
                    if (v == 'reset') _showResetDialog(context, ref, progress);
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'reset', child: Text('Reset progress')),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResetDialog(BuildContext context, WidgetRef ref, Progress progress) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Reset topic?'),
        content: Text('Clear all progress for "${topic.title}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              ref.read(progressMapProvider.notifier).resetTopic(topic.id);
              Navigator.pop(context);
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}

class _TierChip extends StatelessWidget {
  final Tier tier;
  const _TierChip({required this.tier});

  @override
  Widget build(BuildContext context) {
    final color = tier == Tier.intermediate ? AppColors.intermediate : AppColors.advanced;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        tier.label,
        style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w600),
      ),
    );
  }
}
