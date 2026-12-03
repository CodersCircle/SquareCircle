import 'package:flutter/widgets.dart';

/// Elevation presets for Square Circle UI's soft, subtle shadow system.
enum ScElevation {
  /// Flat surface with no drop shadow.
  none,

  /// Ultra-subtle ambient lift (default for cards).
  subtle,

  /// Soft diffused elevation for interactive controls & buttons.
  soft,

  /// Prominent floating elevation for nav bars, FABs, and dialogs.
  floating,
}

/// Builds soft, customizable [BoxShadow] lists for Light and Dark themes.
abstract final class ScShadows {
  static List<BoxShadow> resolve({
    required ScElevation elevation,
    required Color shadowColor,
    required Brightness brightness,
  }) {
    final isDark = brightness == Brightness.dark;
    return switch (elevation) {
      ScElevation.none => const [],
      ScElevation.subtle => [
          BoxShadow(
            color: shadowColor.withValues(alpha: isDark ? 0.28 : 0.045),
            blurRadius: isDark ? 18 : 20,
            spreadRadius: 0,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: shadowColor.withValues(alpha: isDark ? 0.16 : 0.02),
            blurRadius: 6,
            spreadRadius: 0,
            offset: const Offset(0, 2),
          ),
        ],
      ScElevation.soft => [
          BoxShadow(
            color: shadowColor.withValues(alpha: isDark ? 0.34 : 0.065),
            blurRadius: isDark ? 22 : 24,
            spreadRadius: 0,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: shadowColor.withValues(alpha: isDark ? 0.18 : 0.03),
            blurRadius: 8,
            spreadRadius: 0,
            offset: const Offset(0, 2),
          ),
        ],
      ScElevation.floating => [
          BoxShadow(
            color: shadowColor.withValues(alpha: isDark ? 0.44 : 0.09),
            blurRadius: isDark ? 32 : 36,
            spreadRadius: -2,
            offset: const Offset(0, 14),
          ),
          BoxShadow(
            color: shadowColor.withValues(alpha: isDark ? 0.24 : 0.04),
            blurRadius: 12,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
    };
  }
}
