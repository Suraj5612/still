import 'package:flutter/material.dart';

import '../../domain/home_summary.dart';

/// Read-only for now: editing tasks belongs to the planner milestone.
class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task});

  final StudyTask task;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: ListTile(
        leading: Icon(
          task.isDone ? Icons.check_circle : Icons.circle_outlined,
          color: task.isDone ? colors.primary : colors.onSurfaceVariant,
          semanticLabel: task.isDone ? 'Completed' : 'Not completed',
        ),
        title: Text(task.title),
        subtitle: Text('${task.subject} · ${task.estimatedMinutes} min'),
      ),
    );
  }
}
