import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:still/core/database/app_database.dart';

import '../../generated_migrations/schema.dart';

void main() {
  // Fails if tables.dart changes without a new schema version and snapshot.
  test('the schema matches the saved version 1 snapshot', () async {
    final verifier = SchemaVerifier(GeneratedHelper());
    final connection = await verifier.startAt(1);
    final db = AppDatabase(connection);
    addTearDown(db.close);

    await verifier.migrateAndValidate(db, 1);
  });
}
