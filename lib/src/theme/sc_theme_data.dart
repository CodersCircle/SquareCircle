import 'package:material_ui/material_ui.dart';

import '../foundation/sc_colors.dart';
import '../foundation/sc_shadows.dart';
import '../foundation/sc_spacing.dart';
import '../foundation/sc_typography.dart';

/// Complete theme configuration for Square Circle UI.
///
/// Defaults to **Default Light** (`ScThemeData.light()`), with a built-in
/// **Default Dark** (`ScThemeData.dark()`) counterpart.
@immutable
final class ScThemeData {
  const ScThemeData({
    required this.colors,
    required this.typography,
    this.cardRadius = ScRadii.card,
    this.controlRadius = ScRadii.md,
    this.dialogRadius = ScRadii.dialog,
    this.cardElevation = ScElevation.subtle,
    this.borderWidth = 1.0,
    this.customCardShadows,
  });

  /// Default Light theme (default).
  factory ScThemeData.light({
    ScColors? colors,
    String? fontFamily,
    double cardRadius = ScRadii.card,
    double controlRadius = ScRadii.md,
    double dialogRadius = ScRadii.dialog,
    ScElevation cardElevation = ScElevation.subtle,
    double borderWidth = 1.0,
    List<BoxShadow>? customCardShadows,
  }) {
    final resolvedColors = colors ?? ScColors.light;
    return ScThemeData(
      colors: resolvedColors,
      typography: ScTypography.fromColors(resolvedColors, fontFamily: fontFamily),
      cardRadius: cardRadius,
      controlRadius: controlRadius,
      dialogRadius: dialogRadius,
      cardElevation: cardElevation,
      borderWidth: borderWidth,
      customCardShadows: customCardShadows,
    );
  }

  /// Default Dark theme.
  factory ScThemeData.dark({
    ScColors? colors,
    String? fontFamily,
    double cardRadius = ScRadii.card,
    double controlRadius = ScRadii.md,
    double dialogRadius = ScRadii.dialog,
    ScElevation cardElevation = ScElevation.subtle,
    double borderWidth = 1.0,
    List<BoxShadow>? customCardShadows,
  }) {
    final resolvedColors = colors ?? ScColors.dark;
    return ScThemeData(
      colors: resolvedColors,
      typography: ScTypography.fromColors(resolvedColors, fontFamily: fontFamily),
      cardRadius: cardRadius,
      controlRadius: controlRadius,
      dialogRadius: dialogRadius,
      cardElevation: cardElevation,
      borderWidth: borderWidth,
      customCardShadows: customCardShadows,
    );
  }

  final ScColors colors;
  final ScTypography typography;
  final double cardRadius;
  final double controlRadius;
  final double dialogRadius;
  final ScElevation cardElevation;
  final double borderWidth;
  final List<BoxShadow>? customCardShadows;

  Brightness get brightness => colors.brightness;
  bool get isDark => brightness == Brightness.dark;

  /// Resolves shadows for a given [elevation], falling back to the theme's
  /// shadow color and brightness.
  List<BoxShadow> shadowsFor(ScElevation elevation) {
    return ScShadows.resolve(
      elevation: elevation,
      shadowColor: colors.shadow,
      brightness: brightness,
    );
  }

  /// Subtle hairline border used across Square Circle surfaces.
  BorderSide get hairlineBorder => BorderSide(
        color: colors.border.withValues(alpha: isDark ? 0.75 : 0.65),
        width: borderWidth,
      );

  /// Generates a matching Material [ThemeData] for seamless integration with
  /// [MaterialApp].
  ThemeData toMaterialTheme() {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      secondary: colors.accent,
      onSecondary: colors.onAccent,
      error: colors.error,
      onError: Colors.white,
      surface: colors.surface,
      onSurface: colors.textPrimary,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: colors.background,
      dividerColor: colors.divider,
    );
  }

  ScThemeData copyWith({
    ScColors? colors,
    ScTypography? typography,
    double? cardRadius,
    double? controlRadius,
    double? dialogRadius,
    ScElevation? cardElevation,
    double? borderWidth,
    List<BoxShadow>? customCardShadows,
  }) {
    return ScThemeData(
      colors: colors ?? this.colors,
      typography: typography ?? this.typography,
      cardRadius: cardRadius ?? this.cardRadius,
      controlRadius: controlRadius ?? this.controlRadius,
      dialogRadius: dialogRadius ?? this.dialogRadius,
      cardElevation: cardElevation ?? this.cardElevation,
      borderWidth: borderWidth ?? this.borderWidth,
      customCardShadows: customCardShadows ?? this.customCardShadows,
    );
  }
}
