import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:uuid/uuid.dart';

import 'tables.dart';

export 'tables.dart' show SessionStatus, TaskPriority, TaskStatus;

part 'app_database.g.dart';

/// The single SQLite database. `app_database.g.dart` is generated from it:
///   dart run build_runner build
@DriftDatabase(
  tables: [
    UserProfiles,
    Subjects,
    DailyPlans,
    Tasks,
    FocusSessions,
    Reflections,
    SessionEvents,
    AppSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// Tests pass an in-memory executor; the app uses a file on the device.
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'still'));

  /// To change the schema after real data exists:
  /// 1. Edit tables.dart and raise this number.
  /// 2. Add an `onUpgrade` step below. Never delete and recreate tables.
  /// 3. Save the new snapshot and test the upgrade (see README in
  ///    drift_schemas/).
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    beforeOpen: (details) async {
      // SQLite ignores foreign keys unless each connection switches them on.
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
