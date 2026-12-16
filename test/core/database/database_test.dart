import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/common.dart';
import 'package:still/core/database/app_database.dart';

import '../../test_database.dart';

void main() {
  late AppDatabase db;
  setUp(() => db = testDatabase());
  tearDown(() => db.close());

  test('rejects a task that points at a missing plan', () async {
    await expectLater(
      db
          .into(db.tasks)
          .insert(
            TasksCompanion.insert(
              dailyPlanId: 'missing',
              title: 't',
              estimatedMinutes: 25,
            ),
          ),
      throwsA(isA<SqliteException>()),
    );
  });

  test('deleting a task keeps its session history', () async {
    final plan = await db
        .into(db.dailyPlans)
        .insertReturning(
          DailyPlansCompanion.insert(
            planDate: '2026-12-16',
            timezoneName: 'IST',
            utcOffsetMinutes: 330,
          ),
        );
    final task = await db
        .into(db.tasks)
        .insertReturning(
          TasksCompanion.insert(
            dailyPlanId: plan.id,
            title: 'Optics',
            estimatedMinutes: 25,
          ),
        );
    await db
        .into(db.focusSessions)
        .insert(
          FocusSessionsCompanion.insert(
            taskId: Value(task.id),
            taskTitle: task.title,
            plannedDurationMs: 1500000,
            status: SessionStatus.completed,
            startedAt: 0,
          ),
        );

    await db.delete(db.tasks).delete(task);

    final session = await db.select(db.focusSessions).getSingle();
    expect(session.taskId, isNull);
    expect(session.taskTitle, 'Optics');
  });
}
