import 'package:flutter_test/flutter_test.dart';
import 'package:still/features/home/domain/home_summary.dart';
import 'package:still/features/home/presentation/greeting.dart';

HomeSummary _summary({
  int focused = 0,
  int goal = 100,
  List<StudyTask> tasks = const [],
}) => HomeSummary(focusedMinutes: focused, goalMinutes: goal, tasks: tasks);

void main() {
  test('goal progress stays between 0 and 1', () {
    expect(_summary(focused: 50).goalProgress, 0.5);
    expect(_summary(focused: 500).goalProgress, 1);
    expect(_summary(focused: 50, goal: 0).goalProgress, 0);
  });

  test('next task is the first unfinished one', () {
    const done = StudyTask(
      title: 'a',
      subject: 's',
      estimatedMinutes: 1,
      isDone: true,
    );
    const open = StudyTask(title: 'b', subject: 's', estimatedMinutes: 1);

    expect(_summary(tasks: [done, open]).nextTask, open);
    expect(_summary(tasks: [done]).nextTask, isNull);
  });

  test('greeting follows the time of day', () {
    String at(int hour) => greetingFor(DateTime(2026, 1, 1, hour));

    expect(at(4), 'Good evening');
    expect(at(5), 'Good morning');
    expect(at(12), 'Good afternoon');
    expect(at(17), 'Good evening');
  });
}
