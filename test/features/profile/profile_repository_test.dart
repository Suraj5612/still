import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:still/core/database/app_database.dart';
import 'package:still/features/profile/data/profile_repository.dart';

import '../../test_database.dart';

void main() {
  test('creates one profile, then renames it', () async {
    final db = testDatabase();
    addTearDown(db.close);
    final repository = ProfileRepository(db);

    await repository.saveName('  Asha ');
    final first = (await repository.watchProfile().first)!;
    await repository.saveName('Ravi');
    final rows = await db.select(db.userProfiles).get();

    expect(first.displayName, 'Asha');
    expect(rows.single.displayName, 'Ravi');
    expect(rows.single.id, first.id);
  });

  test('rejects blank and over-long names', () {
    final db = testDatabase();
    addTearDown(db.close);
    final repository = ProfileRepository(db);

    expect(() => repository.saveName('   '), throwsArgumentError);
    expect(() => repository.saveName('a' * 41), throwsArgumentError);
  });

  test('the name survives closing and reopening the database', () async {
    final folder = Directory.systemTemp.createTempSync('still_test');
    addTearDown(() => folder.deleteSync(recursive: true));
    final file = File('${folder.path}/still.sqlite');

    final before = AppDatabase(NativeDatabase(file));
    await ProfileRepository(before).saveName('Asha');
    await before.close();

    final after = AppDatabase(NativeDatabase(file));
    addTearDown(after.close);
    final profile = await ProfileRepository(after).watchProfile().first;

    expect(profile?.displayName, 'Asha');
  });
}
