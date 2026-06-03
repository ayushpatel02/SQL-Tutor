import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/enums.dart';
import '../../data/models/user_profile.dart';
import '../../providers/profile_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  int _page = 0;

  final _nameController = TextEditingController();
  ExperienceLevel _level = ExperienceLevel.intermediate;
  String _goal = '';
  int _dailyGoal = 10;

  bool get _canProceed {
    if (_page == 0) return _nameController.text.trim().isNotEmpty;
    if (_page == 1) return _goal.trim().isNotEmpty;
    return true;
  }

  void _next() {
    if (_page < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    final profile = UserProfile(
      name: _nameController.text.trim(),
      experienceLevel: _level,
      goal: _goal.trim(),
      dailyGoalQuestions: _dailyGoal,
      createdAt: DateTime.now(),
    );
    await ref.read(profileProvider.notifier).saveProfile(profile);
    if (mounted) context.go('/');
  }

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Progress dots
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _page ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: i == _page ? cs.primary : cs.outlineVariant,
                    ),
                  );
                }),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (p) => setState(() => _page = p),
                children: [
                  _NamePage(controller: _nameController, onChanged: () => setState(() {})),
                  _ExperiencePage(
                    level: _level,
                    goal: _goal,
                    onLevelChanged: (l) => setState(() => _level = l),
                    onGoalChanged: (g) => setState(() => _goal = g),
                  ),
                  _DailyGoalPage(
                    value: _dailyGoal,
                    onChanged: (v) => setState(() => _dailyGoal = v),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: _canProceed ? _next : null,
                  child: Text(_page == 2 ? 'Get Started' : 'Continue'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NamePage extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onChanged;
  const _NamePage({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          Text('Welcome to SQL Quest', style: tt.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Master T-SQL step by step.', style: tt.bodyLarge),
          const SizedBox(height: 48),
          TextField(
            controller: controller,
            onChanged: (_) => onChanged(),
            decoration: const InputDecoration(
              labelText: 'Your name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person_outline),
            ),
            textCapitalization: TextCapitalization.words,
            autofocus: true,
          ),
        ],
      ),
    );
  }
}

class _ExperiencePage extends StatelessWidget {
  final ExperienceLevel level;
  final String goal;
  final ValueChanged<ExperienceLevel> onLevelChanged;
  final ValueChanged<String> onGoalChanged;

  const _ExperiencePage({
    required this.level,
    required this.goal,
    required this.onLevelChanged,
    required this.onGoalChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          Text('Your experience', style: tt.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 32),
          ...ExperienceLevel.values.map((l) {
            final selected = l == level;
            return GestureDetector(
              onTap: () => onLevelChanged(l),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: selected ? cs.primary : cs.outlineVariant,
                    width: selected ? 2 : 1,
                  ),
                  color: selected ? cs.primaryContainer : cs.surface,
                ),
                child: Row(
                  children: [
                    Icon(
                      selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                      color: selected ? cs.primary : cs.outline,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.label, style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                          Text(l.description, style: tt.bodySmall),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 24),
          TextField(
            onChanged: onGoalChanged,
            decoration: const InputDecoration(
              labelText: 'Learning goal',
              hintText: 'e.g. SQL Server interview prep',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.flag_outlined),
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyGoalPage extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  const _DailyGoalPage({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    const goals = [5, 10, 15, 20, 30];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          Text('Daily goal', style: tt.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('How many questions would you like to answer each day?', style: tt.bodyLarge),
          const SizedBox(height: 40),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: goals.map((g) {
              final selected = g == value;
              return GestureDetector(
                onTap: () => onChanged(g),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: selected ? cs.primary : cs.surfaceContainerHighest,
                  ),
                  child: Text(
                    '$g/day',
                    style: tt.titleMedium?.copyWith(
                      color: selected ? cs.onPrimary : cs.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
