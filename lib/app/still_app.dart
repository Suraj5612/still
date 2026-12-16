import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_theme.dart';
import 'startup_gate.dart';

/// The root widget: app-wide configuration only.
class StillApp extends StatelessWidget {
  const StillApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Still',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      // Light status-bar icons, so they stay readable on the dark background.
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: child!,
      ),
      home: const StartupGate(),
    );
  }
}
