import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../../core/constants/hive_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/enums.dart';
import '../../data/seed/curriculum.dart';
import '../../providers/profile_provider.dart';
import '../../providers/progress_provider.dart';
import '../../providers/streak_provider.dart';
import '../../providers/theme_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);
    final profile = profileAsync.value;
    final streak = ref.watch(streakProvider);
    final progressMap = ref.watch(progressMapProvider).value ?? {};
    final themeMode = ref.watch(themeModeProvider);
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    final mastered = progressMap.values.where((p) => p.mastered).length;
    final totalAnswered = progressMap.values.fold(0, (s, p) => s + p.questionsCompleted);
    final totalCorrect = progressMap.values.fold(0, (s, p) => s + p.correctCount);
    final overallAccuracy = totalAnswered > 0 ? totalCorrect / totalAnswered : 0.0;

    return CustomScrollView(
      slivers: [
        SliverAppBar.large(
          title: Text(profile?.name ?? 'Profile'),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Stats
              _SectionHeader('Stats'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _StatRow(Icons.bolt, AppColors.masteryGold, 'Total XP', '${streak.totalXp}'),
                      _StatRow(Icons.local_fire_department, Colors.orange, 'Current streak', '${streak.currentStreak} days'),
                      _StatRow(Icons.emoji_events_outlined, AppColors.masteryGold, 'Longest streak', '${streak.longestStreak} days'),
                      _StatRow(Icons.quiz_outlined, cs.primary, 'Questions answered', '$totalAnswered'),
                      _StatRow(Icons.percent, cs.primary, 'Overall accuracy', '${(overallAccuracy * 100).round()}%'),
                      _StatRow(Icons.verified_rounded, AppColors.masteryGold, 'Topics mastered', '$mastered'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Profile details
              _SectionHeader('Profile'),
              if (profile != null)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _InfoRow('Name', profile.name),
                        _InfoRow('Experience', profile.experienceLevel.label),
                        _InfoRow('Goal', profile.goal),
                        _InfoRow('Daily goal', '${profile.dailyGoalQuestions} questions/day'),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: () => _editProfile(context, ref),
                          icon: const Icon(Icons.edit_outlined, size: 16),
                          label: const Text('Edit Profile'),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 24),

              // Theme
              _SectionHeader('Appearance'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Theme', style: tt.bodyMedium),
                      SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment(value: ThemeMode.light, label: Text('Light'), icon: Icon(Icons.light_mode, size: 16)),
                          ButtonSegment(value: ThemeMode.system, label: Text('System'), icon: Icon(Icons.brightness_auto, size: 16)),
                          ButtonSegment(value: ThemeMode.dark, label: Text('Dark'), icon: Icon(Icons.dark_mode, size: 16)),
                        ],
                        selected: {themeMode},
                        onSelectionChanged: (s) {
                          final mode = s.first;
                          ref.read(themeModeProvider.notifier).state = mode;
                          Hive.box(kBoxSettings).put(kKeyThemeMode, mode.index);
                        },
                        style: const ButtonStyle(
                          visualDensity: VisualDensity.compact,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Reset per topic
              _SectionHeader('Reset Progress'),
              Card(
                child: ExpansionTile(
                  title: const Text('Reset a topic'),
                  children: allTopics.map((t) {
                    final p = progressMap[t.id];
                    if (p == null || p.questionsCompleted == 0) return const SizedBox.shrink();
                    return ListTile(
                      title: Text(t.title, style: tt.bodyMedium),
                      subtitle: Text('${p.questionsCompleted} answered · ${(p.accuracy * 100).round()}%'),
                      trailing: TextButton(
                        onPressed: () => _confirmReset(context, ref, t.id, t.title),
                        child: const Text('Reset', style: TextStyle(color: AppColors.incorrect)),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.delete_forever_outlined, color: AppColors.incorrect),
                  title: const Text('Reset all progress'),
                  subtitle: const Text('This cannot be undone'),
                  onTap: () => _confirmGlobalReset(context, ref),
                ),
              ),
              const SizedBox(height: 32),
            ]),
          ),
        ),
      ],
    );
  }

  void _editProfile(BuildContext context, WidgetRef ref) {
    final profile = ref.read(profileProvider).value;
    if (profile == null) return;

    final nameCtrl = TextEditingController(text: profile.name);
    final goalCtrl = TextEditingController(text: profile.goal);
    ExperienceLevel level = profile.experienceLevel;
    int dailyGoal = profile.dailyGoalQuestions;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(ctx).viewInsets.bottom + 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Edit Profile', style: Theme.of(ctx).textTheme.titleLarge),
              const SizedBox(height: 16),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: goalCtrl,
                decoration: const InputDecoration(labelText: 'Goal', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<ExperienceLevel>(
                value: level,
                decoration: const InputDecoration(labelText: 'Experience', border: OutlineInputBorder()),
                items: ExperienceLevel.values.map((l) => DropdownMenuItem(value: l, child: Text(l.label))).toList(),
                onChanged: (v) => setModalState(() => level = v!),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text('Daily goal: $dailyGoal'),
                  Expanded(
                    child: Slider(
                      value: dailyGoal.toDouble(),
                      min: 5,
                      max: 30,
                      divisions: 5,
                      label: '$dailyGoal',
                      onChanged: (v) => setModalState(() => dailyGoal = v.round()),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    ref.read(profileProvider.notifier).updateProfile(
                          profile.copyWith(
                            name: nameCtrl.text.trim(),
                            goal: goalCtrl.text.trim(),
                            experienceLevel: level,
                            dailyGoalQuestions: dailyGoal,
                          ),
                        );
                    Navigator.pop(ctx);
                  },
                  child: const Text('Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmReset(BuildContext context, WidgetRef ref, String topicId, String title) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Reset topic?'),
        content: Text('Clear all progress for "$title"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              ref.read(progressMapProvider.notifier).resetTopic(topicId);
              Navigator.pop(context);
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  void _confirmGlobalReset(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Reset everything?'),
        content: const Text('This will delete all progress for all topics. This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.incorrect),
            onPressed: () {
              ref.read(progressMapProvider.notifier).resetAll();
              ref.read(streakProvider.notifier).reset();
              Navigator.pop(context);
            },
            child: const Text('Reset All'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.outline,
              letterSpacing: 0.5,
            ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  const _StatRow(this.icon, this.color, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: tt.bodyMedium)),
          Text(value, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(label, style: tt.bodySmall?.copyWith(color: cs.outline)),
          ),
          Expanded(child: Text(value, style: tt.bodyMedium)),
        ],
      ),
    );
  }
}
