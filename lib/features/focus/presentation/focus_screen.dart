import 'package:flutter/material.dart';

import '../../../core/widgets/coming_soon_screen.dart';

class FocusScreen extends StatelessWidget {
  const FocusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ComingSoonScreen(
      title: 'Focus',
      icon: Icons.timer_outlined,
      description: 'A calm, distraction-free study timer.',
    );
  }
}
