import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Maps the palette onto Material 3 roles, so standard widgets look right
/// without being styled one by one.
abstract final class AppTheme {
  static ThemeData get dark {
    const scheme = ColorScheme.dark(
      primary: AppColors.accent,
      onPrimary: AppColors.background,
      secondary: AppColors.accent,
      onSecondary: AppColors.background,
      secondaryContainer: AppColors.elevatedSurface,
      onSecondaryContainer: AppColors.accent,
      tertiary: AppColors.warning,
      onTertiary: AppColors.background,
      surface: AppColors.background,
      onSurface: AppColors.textPrimary,
      onSurfaceVariant: AppColors.textSecondary,
      surfaceContainer: AppColors.surface,
      surfaceContainerHighest: AppColors.elevatedSurface,
      outline: AppColors.border,
      outlineVariant: AppColors.border,
    );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(minimumSize: const Size(64, 52)),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.elevatedSurface,
      ),
    );
  }
}
