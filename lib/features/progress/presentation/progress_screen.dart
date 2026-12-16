import 'package:flutter/material.dart';

import '../../../core/widgets/coming_soon_screen.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonScreen(
      title: 'Progress',
      icon: Icons.bar_chart_outlined,
      description: 'See your daily and weekly focus time.',
    );
  }
}
