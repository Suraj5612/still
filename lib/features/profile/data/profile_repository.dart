import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';

/// The only code that reads or writes the profile table.
class ProfileRepository {
  ProfileRepository(this._db);

  static const maxNameLength = 40;

  final AppDatabase _db;

  /// Emits null until a profile exists, then again after every change.
  Stream<UserProfile?> watchProfile() => _query().watchSingleOrNull();

  /// Creates the profile the first time and renames it afterwards.
  Future<void> saveName(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty || trimmed.length > maxNameLength) {
      throw ArgumentError.value(name, 'name', 'must be 1-40 characters');
    }

    // A transaction, so two quick saves cannot create two profiles.
    return _db.transaction(() async {
      final existing = await _query().getSingleOrNull();
      if (existing == null) {
        await _db
            .into(_db.userProfiles)
            .insert(UserProfilesCompanion.insert(displayName: trimmed));
      } else {
        await _db
            .update(_db.userProfiles)
            .replace(
              existing.copyWith(
                displayName: trimmed,
                updatedAt: DateTime.now().millisecondsSinceEpoch,
              ),
            );
      }
    });
  }

  SimpleSelectStatement<$UserProfilesTable, UserProfile> _query() =>
      _db.select(_db.userProfiles)..limit(1);
}
