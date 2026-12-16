import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:still/app/still_app.dart';
import 'package:still/core/database/app_database.dart';
import 'package:still/core/database/database_provider.dart';
import 'package:still/features/home/data/home_providers.dart';
import 'package:still/features/profile/data/profile_repository.dart';

import 'test_database.dart';

late AppDatabase _db;

Widget _app() => ProviderScope(
  overrides: [
    databaseProvider.overrideWithValue(_db),
    clockProvider.overrideWithValue(() => DateTime(2026, 12, 16, 9)),
  ],
  child: const StillApp(),
);

int _selectedIndex(WidgetTester tester) =>
    tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex;

void main() {
  setUp(() async {
    _db = testDatabase();
    await ProfileRepository(_db).saveName('Asha');
  });
  tearDown(() => _db.close());

  testWidgets('opens on Home with greeting and sample data', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(find.text('Good morning, Asha'), findsOneWidget);
    expect(find.text('Wednesday, 16 December'), findsOneWidget);
    expect(find.text('70 min'), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(5));
  });

  testWidgets('each tab shows its own screen', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    for (final label in ['Planner', 'Focus', 'Progress', 'Settings']) {
      await tester.tap(find.widgetWithText(NavigationDestination, label));
      await tester.pumpAndSettle();
      // Once in the navigation bar and once as the visible screen title.
      expect(find.text(label), findsNWidgets(2));
      expect(
        find.text('Not built yet'),
        label == 'Settings' ? findsNothing : findsOneWidget,
      );
    }
  });

  testWidgets('Go to Focus switches to the Focus tab', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Go to Focus'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Go to Focus'));
    await tester.pumpAndSettle();

    expect(_selectedIndex(tester), 2);
  });

  testWidgets('system back returns to Home first', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(NavigationDestination, 'Settings'));
    await tester.pumpAndSettle();

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(_selectedIndex(tester), 0);
  });

  testWidgets('no overflow on a small screen with large text', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).first, const Offset(0, -2000));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('first launch asks for a name, then opens Home', (tester) async {
    await _db.delete(_db.userProfiles).go();
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your name'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'Ravi');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Good morning, Ravi'), findsOneWidget);
  });

  testWidgets('the name can be changed in Settings', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(NavigationDestination, 'Settings'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Your name'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Ravi');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Ravi'), findsOneWidget);
  });
}
