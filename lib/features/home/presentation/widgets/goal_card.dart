import 'package:flutter/material.dart';

import '../../domain/home_summary.dart';

class GoalCard extends StatelessWidget {
  const GoalCard({super.key, required this.summary});

  final HomeSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Focused today', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            Text(
              '${summary.focusedMinutes} min',
              style: theme.textTheme.displaySmall,
            ),
            Text(
              'of your ${summary.goalMinutes} min goal',
              style: theme.textTheme.bodyMedium?.copyWith(color: muted),
            ),
            const SizedBox(height: 16),
            // Animates from empty to the current value when first shown.
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: summary.goalProgress),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                minHeight: 8,
                borderRadius: BorderRadius.circular(8),
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                semanticsLabel: 'Daily goal progress',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
