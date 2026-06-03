import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'features/home/home_shell.dart';
import 'features/home/learn/learn_tab.dart';
import 'features/home/quiz/quiz_tab.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/quiz_session/quiz_session_screen.dart';
import 'features/results/results_screen.dart';
import 'features/topic_detail/topic_detail_screen.dart';
import 'providers/profile_provider.dart';

class QuizResultsArgs {
  final String topicId;
  final int correct;
  final int total;
  final int xpEarned;

  const QuizResultsArgs({
    required this.topicId,
    required this.correct,
    required this.total,
    required this.xpEarned,
  });
}

GoRouter buildRouter(WidgetRef ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final profileAsync = ref.read(profileProvider);
      if (profileAsync.isLoading) return null;
      final profile = profileAsync.value;
      final onOnboarding = state.uri.path == '/onboarding';
      if (profile == null && !onOnboarding) return '/onboarding';
      if (profile != null && onOnboarding) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => HomeShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/', builder: (_, __) => const LearnTab()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/quiz', builder: (_, __) => const QuizTab()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
          ]),
        ],
      ),
      GoRoute(
        path: '/topic/:topicId',
        builder: (context, state) =>
            TopicDetailScreen(topicId: state.pathParameters['topicId']!),
      ),
      GoRoute(
        path: '/quiz/session/:topicId',
        builder: (context, state) =>
            QuizSessionScreen(topicId: state.pathParameters['topicId']!),
      ),
      GoRoute(
        path: '/results',
        builder: (context, state) {
          final args = state.extra as QuizResultsArgs;
          return ResultsScreen(args: args);
        },
      ),
    ],
  );
}

final routerProvider = Provider<GoRouter>((ref) {
  // Rebuild when profile changes so the redirect fires
  ref.watch(profileProvider);
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final profileAsync = ref.read(profileProvider);
      if (profileAsync.isLoading) return null;
      final profile = profileAsync.value;
      final onOnboarding = state.uri.path == '/onboarding';
      if (profile == null && !onOnboarding) return '/onboarding';
      if (profile != null && onOnboarding) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => HomeShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/', builder: (_, __) => const LearnTab()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/quiz', builder: (_, __) => const QuizTab()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
          ]),
        ],
      ),
      GoRoute(
        path: '/topic/:topicId',
        builder: (context, state) =>
            TopicDetailScreen(topicId: state.pathParameters['topicId']!),
      ),
      GoRoute(
        path: '/quiz/session/:topicId',
        builder: (context, state) =>
            QuizSessionScreen(topicId: state.pathParameters['topicId']!),
      ),
      GoRoute(
        path: '/results',
        builder: (context, state) {
          final args = state.extra as QuizResultsArgs;
          return ResultsScreen(args: args);
        },
      ),
    ],
  );
});
