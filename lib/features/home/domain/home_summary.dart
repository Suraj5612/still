/// Plain Dart models with no Flutter imports, so they are easy to unit test.
class StudyTask {
  const StudyTask({
    required this.title,
    required this.subject,
    required this.estimatedMinutes,
    this.isDone = false,
  });

  final String title;
  final String subject;
  final int estimatedMinutes;
  final bool isDone;
}

/// Everything the Home screen shows about today.
class HomeSummary {
  const HomeSummary({
    required this.focusedMinutes,
    required this.goalMinutes,
    required this.tasks,
  });

  final int focusedMinutes;
  final int goalMinutes;
  final List<StudyTask> tasks;

  /// Share of the daily goal reached, from 0 to 1.
  double get goalProgress =>
      goalMinutes <= 0 ? 0 : (focusedMinutes / goalMinutes).clamp(0.0, 1.0);

  /// The first unfinished task, or null when there is none.
  StudyTask? get nextTask => tasks.where((task) => !task.isDone).firstOrNull;
}
