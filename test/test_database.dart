import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:still/core/database/app_database.dart';

/// An in-memory database, so tests never touch real data. Streams close
/// immediately, which widget tests need to finish without pending timers.
AppDatabase testDatabase() => AppDatabase(
  DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true),
);
