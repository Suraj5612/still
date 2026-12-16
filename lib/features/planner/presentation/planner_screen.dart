import 'package:flutter/material.dart';

import '../../../core/widgets/coming_soon_screen.dart';

class PlannerScreen extends StatelessWidget {
  const PlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonScreen(
      title: 'Planner',
      icon: Icons.event_note_outlined,
      description: 'Plan your day with tasks, subjects and priorities.',
    );
  }
}
