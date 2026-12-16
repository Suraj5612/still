import 'dart:ui';

/// The palette from AGENTS.md. Widgets should normally read colours through
/// `Theme.of(context)`; this is the single place the hex values are written.
abstract final class AppColors {
  static const background = Color(0xFF0D0F0E);
  static const surface = Color(0xFF171A18);
  static const elevatedSurface = Color(0xFF222724);
  static const accent = Color(0xFFB7E4C7);
  static const textPrimary = Color(0xFFF1F3F1);
  static const textSecondary = Color(0xFF929B94);
  static const border = Color(0xFF303632);
  static const warning = Color(0xFFE8B86D);
}
