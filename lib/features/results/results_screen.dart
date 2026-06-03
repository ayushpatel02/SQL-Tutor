import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/profile_provider.dart';
import '../../providers/streak_provider.dart';
import '../../router.dart';

class ResultsScreen extends ConsumerWidget {
  final QuizResultsArgs args;
  const ResultsScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accuracy = args.total > 0 ? args.correct / args.total : 0.0;
    final streak = ref.watch(streakProvider);
    final profile = ref.watch(profileProvider).value;
    final dailyGoal = profile?.dailyGoalQuestions ?? 10;
    final todayDone = streak.todayCompleted;
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Results'), automaticallyImplyLeading: false),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Score ring
            Center(
              child: _ScoreRing(accuracy: accuracy, size: 140),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                '${args.correct} / ${args.total} correct',
                style: tt.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                _verdict(accuracy),
                style: tt.bodyLarge?.copyWith(color: cs.outline),
              ),
            ),
            const SizedBox(height: 32),

            // XP & streak row
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.bolt,
                    iconColor: AppColors.masteryGold,
                    label: 'XP earned',
                    value: '+${args.xpEarned}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.local_fire_department,
                    iconColor: Colors.orange,
                    label: 'Streak',
                    value: '${streak.currentStreak} day${streak.currentStreak == 1 ? '' : 's'}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Daily goal
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Daily goal', style: tt.titleSmall),
                        Text(
                          '$todayDone / $dailyGoal',
                          style: tt.labelLarge?.copyWith(color: cs.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: (todayDone / dailyGoal).clamp(0.0, 1.0),
                        minHeight: 8,
                      ),
                    ),
                    if (todayDone >= dailyGoal) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.check_circle, color: AppColors.correct, size: 16),
                          const SizedBox(width: 4),
                          Text('Goal reached!',
                              style: tt.bodySmall?.copyWith(color: AppColors.correct)),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Actions
            FilledButton.icon(
              onPressed: () => context.go('/quiz/session/${args.topicId}'),
              icon: const Icon(Icons.replay),
              label: const Text('Practice Again'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => context.go('/topic/${args.topicId}'),
              icon: const Icon(Icons.menu_book_outlined),
              label: const Text('Back to Topic'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => context.go('/'),
              child: const Text('Home'),
            ),
          ],
        ),
      ),
    );
  }

  String _verdict(double accuracy) {
    if (accuracy >= 0.9) return 'Outstanding! Keep it up.';
    if (accuracy >= 0.7) return 'Good work! Review the missed ones.';
    if (accuracy >= 0.5) return 'Getting there — practice makes perfect.';
    return 'Keep practising — you\'ll improve!';
  }
}

class _ScoreRing extends StatelessWidget {
  final double accuracy;
  final double size;
  const _ScoreRing({required this.accuracy, required this.size});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final color = accuracy >= 0.8 ? AppColors.correct : accuracy >= 0.5 ? cs.primary : AppColors.incorrect;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: accuracy,
              strokeWidth: size * 0.08,
              backgroundColor: cs.outlineVariant,
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
          Text(
            '${(accuracy * 100).round()}%',
            style: TextStyle(
              fontSize: size * 0.22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 28),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: tt.bodySmall),
                Text(value,
                    style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
