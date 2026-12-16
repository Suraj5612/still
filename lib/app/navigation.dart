import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The bottom-navigation destinations, in display order.
enum AppTab { home, planner, focus, progress, settings }

/// Which tab is showing. It lives in a provider so that any screen can switch
/// tabs, for example Home's "Start focusing" button.
class SelectedTab extends Notifier<AppTab> {
  @override
  AppTab build() => AppTab.home;

  void select(AppTab tab) => state = tab;
}

final selectedTabProvider = NotifierProvider<SelectedTab, AppTab>(
  SelectedTab.new,
);
