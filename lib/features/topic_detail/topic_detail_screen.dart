import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/models/enums.dart';
import '../../data/models/topic.dart';
import '../../data/seed/curriculum.dart';
import 'widgets/code_example_card.dart';

class TopicDetailScreen extends StatelessWidget {
  final String topicId;
  const TopicDetailScreen({super.key, required this.topicId});

  Topic? get _topic {
    try {
      return allTopics.firstWhere((t) => t.id == topicId);
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final topic = _topic;
    if (topic == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Not found')),
        body: const Center(child: Text('Topic not found.')),
      );
    }

    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: Text(topic.title),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _TierBadge(tier: topic.tier),
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Summary
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Overview', style: tt.titleSmall?.copyWith(color: cs.primary, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(topic.summary, style: tt.bodyMedium?.copyWith(height: 1.5)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Code examples
                if (topic.examples.isNotEmpty) ...[
                  Text('Examples', style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...topic.examples.map((e) => CodeExampleCard(caption: e.caption, code: e.code)),
                  const SizedBox(height: 16),
                ],

                // Reference links
                Text('Learn More', style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ...topic.referenceUrls.map((url) => _RefLink(url: url)),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: FilledButton.icon(
            onPressed: () => context.push('/quiz/session/$topicId'),
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Practice Questions'),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          ),
        ),
      ),
    );
  }
}

class _TierBadge extends StatelessWidget {
  final Tier tier;
  const _TierBadge({required this.tier});

  @override
  Widget build(BuildContext context) {
    final color = tier == Tier.intermediate ? const Color(0xFF0078D4) : const Color(0xFF8764B8);
    return Chip(
      label: Text(tier.label),
      labelStyle: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
      backgroundColor: color.withAlpha(30),
      side: BorderSide.none,
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
    );
  }
}

class _RefLink extends StatelessWidget {
  final String url;
  const _RefLink({required this.url});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final label = Uri.parse(url).host.replaceFirst('www.', '');
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(Icons.open_in_new, color: cs.primary),
        title: Text(label, style: TextStyle(color: cs.primary)),
        subtitle: Text(url, maxLines: 1, overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11)),
        onTap: () async {
          final uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) await launchUrl(uri);
        },
      ),
    );
  }
}
