/// The database schema. Conventions used by every table:
///
/// * `id` is a UUID string.
/// * Columns ending in `At` hold UTC Unix milliseconds.
/// * Calendar dates are `YYYY-MM-DD` text in the user's local calendar.
///
/// Changing anything here needs a schema version bump and a migration. See
/// app_database.dart.
library;

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

/// Columns shared by all tables.
mixin UuidRow on Table {
  TextColumn get id => text().clientDefault(() => const Uuid().v4())();
  IntColumn get createdAt =>
      integer().clientDefault(() => DateTime.now().millisecondsSinceEpoch)();

  @override
  Set<Column> get primaryKey => {id};
}

/// For rows that can be edited. Whoever updates a row must set this.
mixin Updatable on Table {
  IntColumn get updatedAt =>
      integer().clientDefault(() => DateTime.now().millisecondsSinceEpoch)();
}

/// Stored as text, so reordering these values never corrupts old rows.
/// Renaming one does need a migration.
enum TaskPriority { low, medium, high }

enum TaskStatus { pending, inProgress, completed, skipped }

enum SessionStatus { running, paused, completed, abandoned }

class UserProfiles extends Table with UuidRow, Updatable {
  TextColumn get displayName => text().withLength(min: 1, max: 40)();
}

/// Subjects are archived, not deleted, so old records keep their meaning.
class Subjects extends Table with UuidRow, Updatable {
  TextColumn get name => text().withLength(min: 1, max: 60).unique()();
  IntColumn get archivedAt => integer().nullable()();
}

class DailyPlans extends Table with UuidRow, Updatable {
  TextColumn get planDate => text().unique()();
  TextColumn get timezoneName => text()();
  IntColumn get utcOffsetMinutes => integer()();
  IntColumn get goalMinutes => integer().nullable()();
}

@TableIndex(name: 'tasks_daily_plan_id', columns: {#dailyPlanId})
@TableIndex(name: 'tasks_subject_id', columns: {#subjectId})
class Tasks extends Table with UuidRow, Updatable {
  TextColumn get dailyPlanId =>
      text().references(DailyPlans, #id, onDelete: KeyAction.restrict)();
  TextColumn get subjectId => text().nullable().references(
    Subjects,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get title => text().withLength(min: 1, max: 200)();
  IntColumn get estimatedMinutes => integer()();
  TextColumn get priority => textEnum<TaskPriority>().withDefault(
    Constant(TaskPriority.medium.name),
  )();
  TextColumn get status =>
      textEnum<TaskStatus>().withDefault(Constant(TaskStatus.pending.name))();
}

/// History. Deleting a task or subject only clears the link; the copied title
/// and subject name keep the session readable.
@TableIndex(name: 'focus_sessions_started_at', columns: {#startedAt})
@TableIndex(name: 'focus_sessions_task_id', columns: {#taskId})
@TableIndex(name: 'focus_sessions_subject_id', columns: {#subjectId})
class FocusSessions extends Table with UuidRow, Updatable {
  TextColumn get taskId =>
      text().nullable().references(Tasks, #id, onDelete: KeyAction.setNull)();
  TextColumn get subjectId => text().nullable().references(
    Subjects,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get taskTitle => text()();
  TextColumn get subjectName => text().nullable()();
  IntColumn get plannedDurationMs => integer()();
  IntColumn get focusedDurationMs => integer().withDefault(const Constant(0))();
  TextColumn get status => textEnum<SessionStatus>()();
  IntColumn get startedAt => integer()();
  IntColumn get endedAt => integer().nullable()();
}

/// At most one reflection per session; every answer is optional.
class Reflections extends Table with UuidRow, Updatable {
  TextColumn get sessionId => text().unique().references(
    FocusSessions,
    #id,
    onDelete: KeyAction.restrict,
  )();
  TextColumn get learned => text().nullable()();
  TextColumn get difficult => text().nullable()();
  TextColumn get toRevise => text().nullable()();
}

/// What happened during a session (paused, resumed, ...), for recovery.
@TableIndex(
  name: 'session_events_session_time',
  columns: {#sessionId, #occurredAt},
)
class SessionEvents extends Table with UuidRow {
  TextColumn get sessionId =>
      text().references(FocusSessions, #id, onDelete: KeyAction.restrict)();
  TextColumn get type => text()();
  IntColumn get occurredAt => integer()();

  /// Android's monotonic clock, which ignores changes to the wall clock.
  IntColumn get elapsedRealtimeMs => integer().nullable()();
}

/// Simple key/value preferences.
class AppSettings extends Table with UuidRow, Updatable {
  TextColumn get key => text().unique()();
  TextColumn get value => text()();
}
