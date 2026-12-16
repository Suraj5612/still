import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/navigation.dart';
import '../../domain/home_summary.dart';

class UpNextCard extends ConsumerWidget {
  const UpNextCard({super.key, required this.task});

  final StudyTask task;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Card(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Up next',
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(task.title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              '${task.subject} · ${task.estimatedMinutes} min',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            // Only opens the Focus tab; there is no timer yet.
            FilledButton(
              onPressed: () =>
                  ref.read(selectedTabProvider.notifier).select(AppTab.focus),
              child: const Text('Go to Focus'),
            ),
          ],
        ),
      ),
    );
  }
}
