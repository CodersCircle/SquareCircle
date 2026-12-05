import 'package:flutter/widgets.dart';

import 'sc_colors.dart';

/// Typography tokens for Square Circle UI.
///
/// Designed for tight-tracked bold card titles, legible muted body copy, and
/// crisp metadata labels matching the Default visual language.
@immutable
final class ScTypography {
  const ScTypography({
    required this.display,
    required this.headline,
    required this.title,
    required this.cardTitle,
    required this.body,
    required this.bodyMuted,
    required this.label,
    required this.meta,
  });

  factory ScTypography.fromColors(ScColors colors, {String? fontFamily}) {
    return ScTypography(
      display: TextStyle(
        fontFamily: fontFamily,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
        height: 1.15,
        color: colors.textPrimary,
      ),
      headline: TextStyle(
        fontFamily: fontFamily,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.45,
        height: 1.2,
        color: colors.textPrimary,
      ),
      title: TextStyle(
        fontFamily: fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.35,
        height: 1.22,
        color: colors.textPrimary,
      ),
      cardTitle: TextStyle(
        fontFamily: fontFamily,
        fontSize: 17,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.35,
        height: 1.2,
        color: colors.textPrimary,
      ),
      body: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.1,
        height: 1.4,
        color: colors.textPrimary,
      ),
      bodyMuted: TextStyle(
        fontFamily: fontFamily,
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.1,
        height: 1.38,
        color: colors.textSecondary,
      ),
      label: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.15,
        height: 1.2,
        color: colors.textPrimary,
      ),
      meta: TextStyle(
        fontFamily: fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
        height: 1.2,
        color: colors.textMuted,
      ),
    );
  }

  final TextStyle display;
  final TextStyle headline;
  final TextStyle title;
  final TextStyle cardTitle;
  final TextStyle body;
  final TextStyle bodyMuted;
  final TextStyle label;
  final TextStyle meta;

  static ScTypography lerp(ScTypography a, ScTypography b, double t) {
    return ScTypography(
      display: TextStyle.lerp(a.display, b.display, t)!,
      headline: TextStyle.lerp(a.headline, b.headline, t)!,
      title: TextStyle.lerp(a.title, b.title, t)!,
      cardTitle: TextStyle.lerp(a.cardTitle, b.cardTitle, t)!,
      body: TextStyle.lerp(a.body, b.body, t)!,
      bodyMuted: TextStyle.lerp(a.bodyMuted, b.bodyMuted, t)!,
      label: TextStyle.lerp(a.label, b.label, t)!,
      meta: TextStyle.lerp(a.meta, b.meta, t)!,
    );
  }
}
