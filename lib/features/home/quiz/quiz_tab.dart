import 'package:flutter/material.dart';
import '../../../data/models/enums.dart';
import '../../../data/seed/curriculum.dart';
import 'widgets/quiz_topic_tile.dart';

class QuizTab extends StatelessWidget {
  const QuizTab({super.key});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        SliverAppBar.large(title: const Text('Quiz')),
        for (final tier in Tier.values) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
              child: Text(
                tier.label,
                style: tt.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: tier == Tier.intermediate
                      ? const Color(0xFF0078D4)
                      : const Color(0xFF8764B8),
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) {
                final topics = allTopics.where((t) => t.tier == tier).toList();
                return QuizTopicTile(topic: topics[i]);
              },
              childCount: allTopics.where((t) => t.tier == tier).length,
            ),
          ),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
