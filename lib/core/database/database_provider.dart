import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

/// One database for the whole app. Tests override this provider.
final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});
