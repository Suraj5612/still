import 'package:flutter/material.dart';

import '../../../core/widgets/screen_body.dart';
import 'name_form.dart';

/// Shown once, on first launch. No account and no internet.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: ScreenBody(
          children: [
            const SizedBox(height: 48),
            Text('Still', style: theme.textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Find your focus. Stay with it.',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 40),
            Text('What should we call you?', style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              'Your name is stored only in this app. No account needed.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            const NameForm(buttonLabel: 'Continue'),
          ],
        ),
      ),
    );
  }
}
