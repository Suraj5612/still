import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/focus/presentation/focus_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/planner/presentation/planner_screen.dart';
import '../features/progress/presentation/progress_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import 'navigation.dart';

/// The frame around the five main screens: a body and the bottom bar.
class AppShell extends ConsumerWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(selectedTabProvider);
    void select(AppTab next) =>
        ref.read(selectedTabProvider.notifier).select(next);

    // On any other tab, Android's back gesture returns to Home instead of
    // closing the app.
    return PopScope(
      canPop: tab == AppTab.home,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) select(AppTab.home);
      },
      child: Scaffold(
        // IndexedStack keeps every screen alive, so scroll positions survive
        // tab switches. The children must follow the order of AppTab.
        body: SafeArea(
          child: IndexedStack(
            index: tab.index,
            children: const [
              HomeScreen(),
              PlannerScreen(),
              FocusScreen(),
              ProgressScreen(),
              SettingsScreen(),
            ],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab.index,
          onDestinationSelected: (index) => select(AppTab.values[index]),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.event_note_outlined),
              selectedIcon: Icon(Icons.event_note),
              label: 'Planner',
            ),
            NavigationDestination(
              icon: Icon(Icons.timer_outlined),
              selectedIcon: Icon(Icons.timer),
              label: 'Focus',
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined),
              selectedIcon: Icon(Icons.bar_chart),
              label: 'Progress',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
