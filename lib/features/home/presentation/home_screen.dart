import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/screen_body.dart';
import '../../profile/data/profile_providers.dart';
import '../data/home_providers.dart';
import 'greeting.dart';
import 'widgets/goal_card.dart';
import 'widgets/task_tile.dart';
import 'widgets/up_next_card.dart';

/// Composes the Home cards. The details live in the widgets folder.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(homeSummaryProvider);
    final now = ref.watch(clockProvider)();
    final name = ref.watch(profileProvider).value?.displayName;
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final nextTask = summary.nextTask;

    return ScreenBody(
      children: [
        Text(
          longDate(now),
          style: theme.textTheme.bodyMedium?.copyWith(color: muted),
        ),
        const SizedBox(height: 4),
        Text(
          name == null ? greetingFor(now) : '${greetingFor(now)}, $name',
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          'Find your focus. Stay with it.',
          style: theme.textTheme.bodyMedium?.copyWith(color: muted),
        ),
        const SizedBox(height: 24),
        GoalCard(summary: summary),
        if (nextTask != null) ...[
          const SizedBox(height: 16),
          UpNextCard(task: nextTask),
        ],
        const SizedBox(height: 32),
        Text("Today's plan", style: theme.textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(
          'Sample data for preview',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.tertiary,
          ),
        ),
        const SizedBox(height: 12),
        for (final task in summary.tasks) ...[
          TaskTile(task: task),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}
