import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/home_summary.dart';

/// Hard-coded sample data. Once the database exists, this provider will read
/// from a repository instead and the widgets can stay largely as they are.
final homeSummaryProvider = Provider<HomeSummary>((ref) {
  return const HomeSummary(
    focusedMinutes: 70,
    goalMinutes: 180,
    tasks: [
      StudyTask(
        title: 'Revise integration by parts',
        subject: 'Mathematics',
        estimatedMinutes: 45,
        isDone: true,
      ),
      StudyTask(
        title: 'Practise projectile motion problems',
        subject: 'Physics',
        estimatedMinutes: 45,
      ),
      StudyTask(
        title: 'Summarise chapter 4',
        subject: 'Chemistry',
        estimatedMinutes: 25,
      ),
    ],
  );
});

/// The current time, injectable so tests can fix it.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);
