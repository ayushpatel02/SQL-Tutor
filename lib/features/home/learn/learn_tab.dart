import 'package:flutter/material.dart';
import '../../../data/models/enums.dart';
import '../../../data/seed/curriculum.dart';
import 'widgets/topic_list_tile.dart';

class LearnTab extends StatelessWidget {
  const LearnTab({super.key});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return CustomScrollView(
      slivers: [
        SliverAppBar.large(
          title: const Text('Learn'),
          floating: true,
        ),
        ..._buildSections(context, Tier.intermediate, tt, cs),
        ..._buildSections(context, Tier.advanced, tt, cs),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  List<Widget> _buildSections(
      BuildContext context, Tier tier, TextTheme tt, ColorScheme cs) {
    final tierTopics = allTopics.where((t) => t.tier == tier).toList();
    final categories = tierTopics.map((t) => t.category).toSet().toList();

    final sections = <Widget>[];

    // Tier header
    sections.add(SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 4),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 20,
              decoration: BoxDecoration(
                color: tier == Tier.intermediate
                    ? const Color(0xFF0078D4)
                    : const Color(0xFF8764B8),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              tier == Tier.intermediate ? 'Intermediate' : 'Advanced',
              style: tt.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    ));

    for (final cat in categories) {
      final catTopics = tierTopics.where((t) => t.category == cat).toList();

      sections.add(SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            cat,
            style: tt.labelLarge?.copyWith(color: cs.outline, letterSpacing: 0.5),
          ),
        ),
      ));

      sections.add(SliverList(
        delegate: SliverChildBuilderDelegate(
          (_, i) => TopicListTile(topic: catTopics[i]),
          childCount: catTopics.length,
        ),
      ));
    }

    return sections;
  }
}
