import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/profile/data/profile_providers.dart';
import '../features/profile/presentation/onboarding_screen.dart';
import 'app_shell.dart';

/// Picks the first screen based on what the database holds.
class StartupGate extends ConsumerWidget {
  const StartupGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(profileProvider)
        .when(
          data: (profile) =>
              profile == null ? const OnboardingScreen() : const AppShell(),
          // Reading takes a few milliseconds; a spinner would only flicker.
          loading: () => const Scaffold(),
          // Never fall through to onboarding here: the data may still exist.
          error: (error, _) => Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Still could not open its data.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => ref.invalidate(profileProvider),
                      child: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
  }
}
